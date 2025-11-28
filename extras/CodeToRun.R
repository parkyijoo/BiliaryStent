# =====================================================
# Biliary Stent: Metal vs Plastic Analysis
# Multi-center Study Analysis Code
# Version: 2025-11-28
# =====================================================
#
# Execute all the R codes
# (QnA: Yiju Park / yijoo0320@yuhs.ac / 010-7670-6891)
#
# =====================================================

# Library Setting
library(BiliaryStentNoPS)

# Optional: specify where the temporary files (used by the Andromeda package) will be created:
options(andromedaTempFolder = "s:/andromedaTemp")

# Maximum number of cores to be used:
maxCores <- parallel::detectCores()

# The folder where the study intermediate and result files will be written:
outputFolder <- "~/result/BiliaryStentNoPS"

# ====================================================
#
# Details for connecting to the server: Modify connectionDetails according to your institution
#
# ====================================================

connectionDetails <- DatabaseConnector::createConnectionDetails(dbms = "pdw",                         # modify dbms(e.g., sql server)
                                                                server = Sys.getenv("PDW_SERVER"),    # modify server address
                                                                user = NULL,                          # modify user (server username)
                                                                password = NULL,                      # modify password
                                                                port = Sys.getenv("PDW_PORT"),        # modify port
                                                                pathToDriver = "~/jdbc")

# The name of the database schema where the CDM data can be found:
cdmDatabaseSchema <- "CDM_IBM_MDCD_V1153.dbo"                                                         # modify schema

# The name of the database schema and table where the study-specific cohorts will be instantiated:
cohortDatabaseSchema <- "scratch.dbo"                                                                 # modify schema
cohortTable <- "mschuemi_skeleton"                                                                    # modify tablename

# Some meta-information that will be used by the export function:
databaseId <- "Synpuf"                                                                                # modify database id (e.g., YUHS)
databaseName <- databaseId                                
databaseDescription <- databaseId                         

# ====================================================

Sys.setlocale(category = "LC_ALL", locale = "english")

# For Oracle: define a schema that can be used to emulate temp tables:
oracleTempSchema <- NULL

execute(connectionDetails = connectionDetails,
        cdmDatabaseSchema = cdmDatabaseSchema,
        cohortDatabaseSchema = cohortDatabaseSchema,
        cohortTable = cohortTable,
        oracleTempSchema = oracleTempSchema,
        outputFolder = outputFolder,
        databaseId = databaseId,
        databaseName = databaseName,
        databaseDescription = databaseDescription,
        createCohorts = TRUE,
        synthesizePositiveControls = TRUE,
        runAnalyses = TRUE,
        packageResults = TRUE,
        maxCores = maxCores)

# resultsZipFile <- file.path(outputFolder, "export", paste0("Results_", databaseId, ".zip"))
# dataFolder <- file.path(outputFolder, "shinyData")
# 
# # You can inspect the results if you want:
# prepareForEvidenceExplorer(resultsZipFile = resultsZipFile, dataFolder = dataFolder)
# launchEvidenceExplorer(dataFolder = dataFolder, blind = TRUE, launch.browser = FALSE)
# 
# # Upload the results to the OHDSI SFTP server:
# privateKeyFileName <- ""
# userName <- ""
# uploadResults(outputFolder, privateKeyFileName, userName)