USE [SportsDW]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/****** Object:  StoredProcedure [silver].[load_sports_training_dataset] ******/
DROP PROCEDURE [silver].[load_sports_training_dataset]
GO
/****** Object:  StoredProcedure [silver].[load_players_fifa] ******/
DROP PROCEDURE [silver].[load_players_fifa]
GO
/****** Object:  StoredProcedure [silver].[load_injury_data] ******/
DROP PROCEDURE [silver].[load_injury_data]
GO
/****** Object:  StoredProcedure [silver].[load_High_Accuracy_Sport_Injury_Dataset] ******/
DROP PROCEDURE [silver].[load_High_Accuracy_Sport_Injury_Dataset]
GO
ALTER TABLE [silver].[sports_training_dataset] DROP CONSTRAINT [DF__sports_tr__dwh_c__7A672E12]
GO
ALTER TABLE [silver].[players_fifa] DROP CONSTRAINT [DF__players_f__dwh_c__787EE5A0]
GO
ALTER TABLE [silver].[injury_data] DROP CONSTRAINT [DF__injury_da__dwh_c__76969D2E]
GO
ALTER TABLE [silver].[High_Accuracy_Sport_Injury_Dataset] DROP CONSTRAINT [DF__High_Accu__dwh_c__74AE54BC]
GO
ALTER TABLE [gold].[fact_injury_data] DROP CONSTRAINT [DF__fact_inju__dwh_c__123EB7A3]
GO
ALTER TABLE [gold].[fact_injury_analysis] DROP CONSTRAINT [DF__fact_inju__dwh_c__0F624AF8]
GO
/****** Object:  Table [silver].[sports_training_dataset] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[silver].[sports_training_dataset]') AND type in (N'U'))
DROP TABLE [silver].[sports_training_dataset]
GO
/****** Object:  Table [silver].[players_fifa] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[silver].[players_fifa]') AND type in (N'U'))
DROP TABLE [silver].[players_fifa]
GO
/****** Object:  Table [silver].[injury_data] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[silver].[injury_data]') AND type in (N'U'))
DROP TABLE [silver].[injury_data]
GO
/****** Object:  Table [silver].[High_Accuracy_Sport_Injury_Dataset] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[silver].[High_Accuracy_Sport_Injury_Dataset]') AND type in (N'U'))
DROP TABLE [silver].[High_Accuracy_Sport_Injury_Dataset]
GO
/****** Object:  Table [gold].[fact_injury_data] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[gold].[fact_injury_data]') AND type in (N'U'))
DROP TABLE [gold].[fact_injury_data]
GO
/****** Object:  Table [gold].[fact_injury_analysis] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[gold].[fact_injury_analysis]') AND type in (N'U'))
DROP TABLE [gold].[fact_injury_analysis]
GO
/****** Object:  Table [gold].[dim_sport] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[gold].[dim_sport]') AND type in (N'U'))
DROP TABLE [gold].[dim_sport]
GO
/****** Object:  Table [gold].[dim_players] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[gold].[dim_players]') AND type in (N'U'))
DROP TABLE [gold].[dim_players]
GO
/****** Object:  Table [bronze].[sports_training_dataset] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[bronze].[sports_training_dataset]') AND type in (N'U'))
DROP TABLE [bronze].[sports_training_dataset]
GO
/****** Object:  Table [bronze].[players_fifa] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[bronze].[players_fifa]') AND type in (N'U'))
DROP TABLE [bronze].[players_fifa]
GO
/****** Object:  Table [bronze].[injury_data] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[bronze].[injury_data]') AND type in (N'U'))
DROP TABLE [bronze].[injury_data]
GO
/****** Object:  Table [bronze].[High_Accuracy_Sport_Injury_Dataset] ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[bronze].[High_Accuracy_Sport_Injury_Dataset]') AND type in (N'U'))
DROP TABLE [bronze].[High_Accuracy_Sport_Injury_Dataset]
GO
/****** Object:  Schema [silver] ******/
DROP SCHEMA [silver]
GO
/****** Object:  Schema [gold] ******/
DROP SCHEMA [gold]
GO
/****** Object:  Schema [bronze] ******/
DROP SCHEMA [bronze]
GO
/****** Object:  Schema [bronze] ******/
CREATE SCHEMA [bronze]
GO
/****** Object:  Schema [gold] ******/
CREATE SCHEMA [gold]
GO
/****** Object:  Schema [silver] ******/
CREATE SCHEMA [silver]
GO
/****** Object:  Table [bronze].[High_Accuracy_Sport_Injury_Dataset] ******/
CREATE TABLE [bronze].[High_Accuracy_Sport_Injury_Dataset](
	[Age] [tinyint] NULL,
	[Gender] [bit] NULL,
	[Height_cm] [float] NULL,
	[Weight_kg] [float] NULL,
	[BMI] [float] NULL,
	[Training_Frequency] [tinyint] NULL,
	[Training_Duration] [tinyint] NULL,
	[Warmup_Time] [tinyint] NULL,
	[Sleep_Hours] [float] NULL,
	[Flexibility_Score] [float] NULL,
	[Muscle_Asymmetry] [float] NULL,
	[Recovery_Time] [tinyint] NULL,
	[Injury_History] [tinyint] NULL,
	[Stress_Level] [tinyint] NULL,
	[Training_Intensity] [float] NULL,
	[Injury_Risk] [bit] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[injury_data] ******/
CREATE TABLE [bronze].[injury_data](
	[Player_Age] [tinyint] NULL,
	[Player_Weight] [float] NULL,
	[Player_Height] [float] NULL,
	[Previous_Injuries] [bit] NULL,
	[Training_Intensity] [float] NULL,
	[Recovery_Time] [tinyint] NULL,
	[Likelihood_of_Injury] [bit] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[players_fifa] ******/
CREATE TABLE [bronze].[players_fifa](
	[ID] [int] NULL,
	[Name] [nvarchar](50) NULL,
	[FullName] [nvarchar](50) NULL,
	[Age] [tinyint] NULL,
	[Height] [tinyint] NULL,
	[Weight] [tinyint] NULL,
	[PhotoUrl] [nvarchar](50) NULL,
	[Nationality] [nvarchar](50) NULL,
	[Overall] [tinyint] NULL,
	[Potential] [tinyint] NULL,
	[Growth] [tinyint] NULL,
	[TotalStats] [smallint] NULL,
	[BaseStats] [smallint] NULL,
	[Positions] [nvarchar](50) NULL,
	[BestPosition] [nvarchar](50) NULL,
	[Club] [nvarchar](50) NULL,
	[ValueEUR] [int] NULL,
	[WageEUR] [int] NULL,
	[ReleaseClause] [int] NULL,
	[ClubPosition] [nvarchar](50) NULL,
	[ContractUntil] [smallint] NULL,
	[ClubNumber] [tinyint] NULL,
	[ClubJoined] [smallint] NULL,
	[OnLoad] [bit] NULL,
	[NationalTeam] [nvarchar](50) NULL,
	[NationalPosition] [nvarchar](50) NULL,
	[NationalNumber] [tinyint] NULL,
	[PreferredFoot] [nvarchar](50) NULL,
	[IntReputation] [tinyint] NULL,
	[WeakFoot] [tinyint] NULL,
	[SkillMoves] [tinyint] NULL,
	[AttackingWorkRate] [nvarchar](50) NULL,
	[DefensiveWorkRate] [nvarchar](50) NULL,
	[PaceTotal] [tinyint] NULL,
	[ShootingTotal] [tinyint] NULL,
	[PassingTotal] [tinyint] NULL,
	[DribblingTotal] [tinyint] NULL,
	[DefendingTotal] [tinyint] NULL,
	[PhysicalityTotal] [tinyint] NULL,
	[Crossing] [tinyint] NULL,
	[Finishing] [tinyint] NULL,
	[HeadingAccuracy] [tinyint] NULL,
	[ShortPassing] [tinyint] NULL,
	[Volleys] [tinyint] NULL,
	[Dribbling] [tinyint] NULL,
	[Curve] [tinyint] NULL,
	[FKAccuracy] [tinyint] NULL,
	[LongPassing] [tinyint] NULL,
	[BallControl] [tinyint] NULL,
	[Acceleration] [tinyint] NULL,
	[SprintSpeed] [tinyint] NULL,
	[Agility] [tinyint] NULL,
	[Reactions] [tinyint] NULL,
	[Balance] [tinyint] NULL,
	[ShotPower] [tinyint] NULL,
	[Jumping] [tinyint] NULL,
	[Stamina] [tinyint] NULL,
	[Strength] [tinyint] NULL,
	[LongShots] [tinyint] NULL,
	[Aggression] [tinyint] NULL,
	[Interceptions] [tinyint] NULL,
	[Positioning] [tinyint] NULL,
	[Vision] [tinyint] NULL,
	[Penalties] [tinyint] NULL,
	[Composure] [tinyint] NULL,
	[Marking] [tinyint] NULL,
	[StandingTackle] [tinyint] NULL,
	[SlidingTackle] [tinyint] NULL,
	[GKDiving] [tinyint] NULL,
	[GKHandling] [tinyint] NULL,
	[GKKicking] [tinyint] NULL,
	[GKPositioning] [tinyint] NULL,
	[GKReflexes] [tinyint] NULL,
	[STRating] [tinyint] NULL,
	[LWRating] [tinyint] NULL,
	[LFRating] [tinyint] NULL,
	[CFRating] [tinyint] NULL,
	[RFRating] [tinyint] NULL,
	[RWRating] [tinyint] NULL,
	[CAMRating] [tinyint] NULL,
	[LMRating] [tinyint] NULL,
	[CMRating] [tinyint] NULL,
	[RMRating] [tinyint] NULL,
	[LWBRating] [tinyint] NULL,
	[CDMRating] [tinyint] NULL,
	[RWBRating] [tinyint] NULL,
	[LBRating] [tinyint] NULL,
	[CBRating] [tinyint] NULL,
	[RBRating] [tinyint] NULL,
	[GKRating] [tinyint] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[sports_training_dataset] ******/
CREATE TABLE [bronze].[sports_training_dataset](
	[Athlete_ID] [tinyint] NULL,
	[Age] [tinyint] NULL,
	[Gender] [nvarchar](50) NULL,
	[Sport_Type] [nvarchar](50) NULL,
	[Session_ID] [money] NULL,
	[Date] [date] NULL,
	[Session_Duration] [tinyint] NULL,
	[Heart_Rate_Avg] [tinyint] NULL,
	[Speed_Avg] [float] NULL,
	[Distance_Covered] [smallint] NULL,
	[Endurance_Score] [float] NULL,
	[Technique_Score] [float] NULL,
	[Performance_Level] [nvarchar](50) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_players] ******/
CREATE TABLE [gold].[dim_players](
	[player_key] [int] IDENTITY(1,1) NOT NULL,
	[player_id] [int] NULL,
	[name] [nvarchar](100) NULL,
	[full_name] [nvarchar](150) NULL,
	[age] [int] NULL,
	[height] [int] NULL,
	[weight] [int] NULL,
	[nationality] [nvarchar](100) NULL,
	[preferred_foot] [nvarchar](10) NULL,
	[best_position] [nvarchar](20) NULL,
	[club] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[player_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_sport] ******/
CREATE TABLE [gold].[dim_sport](
	[sport_key] [int] IDENTITY(1,1) NOT NULL,
	[sport_type] [nvarchar](50) NULL,
	[gender] [nvarchar](10) NULL,
PRIMARY KEY CLUSTERED 
(
	[sport_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[fact_injury_analysis] ******/
CREATE TABLE [gold].[fact_injury_analysis](
	[fact_key] [int] IDENTITY(1,1) NOT NULL,
	[player_key] [int] NULL,
	[sport_key] [int] NULL,
	[age] [int] NULL,
	[gender] [nvarchar](10) NULL,
	[height_cm] [float] NULL,
	[weight_kg] [float] NULL,
	[bmi] [float] NULL,
	[training_frequency] [int] NULL,
	[training_duration] [int] NULL,
	[training_intensity] [float] NULL,
	[warmup_time] [int] NULL,
	[sleep_hours] [float] NULL,
	[recovery_time] [int] NULL,
	[flexibility_score] [float] NULL,
	[muscle_asymmetry] [float] NULL,
	[stress_level] [int] NULL,
	[injury_history] [int] NULL,
	[previous_injuries] [int] NULL,
	[likelihood_of_injury] [int] NULL,
	[injury_risk] [nvarchar](10) NULL,
	[dwh_create_date] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[fact_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[fact_injury_data] ******/
CREATE TABLE [gold].[fact_injury_data](
	[fact_key] [int] IDENTITY(1,1) NOT NULL,
	[player_age] [int] NULL,
	[player_weight] [float] NULL,
	[player_height] [float] NULL,
	[previous_injuries] [int] NULL,
	[training_intensity] [float] NULL,
	[recovery_time] [int] NULL,
	[likelihood_of_injury] [int] NULL,
	[dwh_create_date] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[fact_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[High_Accuracy_Sport_Injury_Dataset] ******/
CREATE TABLE [silver].[High_Accuracy_Sport_Injury_Dataset](
	[Age] [int] NULL,
	[Gender] [nvarchar](10) NULL,
	[Height_cm] [float] NULL,
	[Weight_kg] [float] NULL,
	[BMI] [float] NULL,
	[Training_Frequency] [int] NULL,
	[Training_Duration] [int] NULL,
	[Warmup_Time] [int] NULL,
	[Sleep_Hours] [float] NULL,
	[Flexibility_Score] [float] NULL,
	[Muscle_Asymmetry] [float] NULL,
	[Recovery_Time] [int] NULL,
	[Injury_History] [int] NULL,
	[Stress_Level] [int] NULL,
	[Training_Intensity] [float] NULL,
	[Injury_Risk] [nvarchar](10) NULL,
	[dwh_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[injury_data] ******/
CREATE TABLE [silver].[injury_data](
	[Player_Age] [int] NULL,
	[Player_Weight] [float] NULL,
	[Player_Height] [float] NULL,
	[Previous_Injuries] [int] NULL,
	[Training_Intensity] [float] NULL,
	[Recovery_Time] [int] NULL,
	[Likelihood_of_Injury] [int] NULL,
	[dwh_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[players_fifa] ******/
CREATE TABLE [silver].[players_fifa](
	[ID] [int] NULL,
	[Name] [nvarchar](100) NULL,
	[FullName] [nvarchar](150) NULL,
	[Age] [int] NULL,
	[Height] [int] NULL,
	[Weight] [int] NULL,
	[PhotoUrl] [nvarchar](255) NULL,
	[Nationality] [nvarchar](100) NULL,
	[Overall] [int] NULL,
	[Potential] [int] NULL,
	[Growth] [int] NULL,
	[TotalStats] [int] NULL,
	[BaseStats] [int] NULL,
	[Positions] [nvarchar](50) NULL,
	[BestPosition] [nvarchar](20) NULL,
	[Club] [nvarchar](100) NULL,
	[ValueEUR] [int] NULL,
	[WageEUR] [int] NULL,
	[ReleaseClause] [int] NULL,
	[ClubPosition] [nvarchar](20) NULL,
	[ContractUntil] [int] NULL,
	[ClubNumber] [int] NULL,
	[ClubJoined] [int] NULL,
	[OnLoad] [nvarchar](10) NULL,
	[NationalTeam] [nvarchar](100) NULL,
	[NationalPosition] [nvarchar](20) NULL,
	[NationalNumber] [int] NULL,
	[PreferredFoot] [nvarchar](10) NULL,
	[IntReputation] [int] NULL,
	[WeakFoot] [int] NULL,
	[SkillMoves] [int] NULL,
	[AttackingWorkRate] [nvarchar](20) NULL,
	[DefensiveWorkRate] [nvarchar](20) NULL,
	[PaceTotal] [int] NULL,
	[ShootingTotal] [int] NULL,
	[PassingTotal] [int] NULL,
	[DribblingTotal] [int] NULL,
	[DefendingTotal] [int] NULL,
	[PhysicalityTotal] [int] NULL,
	[Crossing] [int] NULL,
	[Finishing] [int] NULL,
	[HeadingAccuracy] [int] NULL,
	[ShortPassing] [int] NULL,
	[Volleys] [int] NULL,
	[Dribbling] [int] NULL,
	[Curve] [int] NULL,
	[FKAccuracy] [int] NULL,
	[LongPassing] [int] NULL,
	[BallControl] [int] NULL,
	[Acceleration] [int] NULL,
	[SprintSpeed] [int] NULL,
	[Agility] [int] NULL,
	[Reactions] [int] NULL,
	[Balance] [int] NULL,
	[ShotPower] [int] NULL,
	[Jumping] [int] NULL,
	[Stamina] [int] NULL,
	[Strength] [int] NULL,
	[LongShots] [int] NULL,
	[Aggression] [int] NULL,
	[Interceptions] [int] NULL,
	[Positioning] [int] NULL,
	[Vision] [int] NULL,
	[Penalties] [int] NULL,
	[Composure] [int] NULL,
	[Marking] [int] NULL,
	[StandingTackle] [int] NULL,
	[SlidingTackle] [int] NULL,
	[GKDiving] [int] NULL,
	[GKHandling] [int] NULL,
	[GKKicking] [int] NULL,
	[GKPositioning] [int] NULL,
	[GKReflexes] [int] NULL,
	[STRating] [int] NULL,
	[LWRating] [int] NULL,
	[LFRating] [int] NULL,
	[CFRating] [int] NULL,
	[RFRating] [int] NULL,
	[RWRating] [int] NULL,
	[CAMRating] [int] NULL,
	[LMRating] [int] NULL,
	[CMRating] [int] NULL,
	[RMRating] [int] NULL,
	[LWBRating] [int] NULL,
	[CDMRating] [int] NULL,
	[RWBRating] [int] NULL,
	[LBRating] [int] NULL,
	[CBRating] [int] NULL,
	[RBRating] [int] NULL,
	[GKRating] [int] NULL,
	[dwh_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[sports_training_dataset] ******/
CREATE TABLE [silver].[sports_training_dataset](
	[Athlete_ID] [int] NULL,
	[Age] [int] NULL,
	[Gender] [nvarchar](10) NULL,
	[Sport_Type] [nvarchar](50) NULL,
	[Session_ID] [decimal](18, 2) NULL,
	[Date] [date] NULL,
	[Session_Duration] [int] NULL,
	[Heart_Rate_Avg] [int] NULL,
	[Speed_Avg] [float] NULL,
	[Distance_Covered] [int] NULL,
	[Endurance_Score] [float] NULL,
	[Technique_Score] [float] NULL,
	[Performance_Level] [nvarchar](20) NULL,
	[dwh_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [gold].[dim_players] ON 
GO
SET IDENTITY_INSERT [gold].[dim_players] OFF
GO
SET IDENTITY_INSERT [gold].[dim_sport] ON 
GO
SET IDENTITY_INSERT [gold].[dim_sport] OFF
GO
SET IDENTITY_INSERT [gold].[fact_injury_analysis] ON 
GO
SET IDENTITY_INSERT [gold].[fact_injury_analysis] OFF
GO
SET IDENTITY_INSERT [gold].[fact_injury_data] ON 
GO
SET IDENTITY_INSERT [gold].[fact_injury_data] OFF
GO
ALTER TABLE [gold].[fact_injury_analysis] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
ALTER TABLE [gold].[fact_injury_data] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
ALTER TABLE [silver].[High_Accuracy_Sport_Injury_Dataset] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
ALTER TABLE [silver].[injury_data] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
ALTER TABLE [silver].[players_fifa] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
ALTER TABLE [silver].[sports_training_dataset] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
/****** Object:  StoredProcedure [silver].[load_High_Accuracy_Sport_Injury_Dataset] ******/
-- ============================================
-- SP 1
-- ============================================
CREATE   PROCEDURE [silver].[load_High_Accuracy_Sport_Injury_Dataset]
AS
BEGIN
    PRINT '>> Truncating...';
    TRUNCATE TABLE silver.High_Accuracy_Sport_Injury_Dataset;

    PRINT '>> Loading...';
        Age, Gender, Height_cm, Weight_kg, BMI,
        Training_Frequency, Training_Duration, Warmup_Time,
        Sleep_Hours, Flexibility_Score, Muscle_Asymmetry,
        Recovery_Time, Injury_History, Stress_Level,
        Training_Intensity, Injury_Risk
    )
    SELECT
        TRY_CAST(Age AS INT),
        CASE WHEN Gender = 1 THEN 'Male' ELSE 'Female' END,
        TRY_CAST(Height_cm AS FLOAT),
        TRY_CAST(Weight_kg AS FLOAT),
        TRY_CAST(BMI AS FLOAT),
        TRY_CAST(Training_Frequency AS INT),
        TRY_CAST(Training_Duration AS INT),
        TRY_CAST(Warmup_Time AS INT),
        TRY_CAST(Sleep_Hours AS FLOAT),
        TRY_CAST(Flexibility_Score AS FLOAT),
        TRY_CAST(Muscle_Asymmetry AS FLOAT),
        TRY_CAST(Recovery_Time AS INT),
        TRY_CAST(Injury_History AS INT),
        TRY_CAST(Stress_Level AS INT),
        TRY_CAST(Training_Intensity AS FLOAT),
        CASE WHEN Injury_Risk = 1 THEN 'Yes' ELSE 'No' END
    FROM bronze.High_Accuracy_Sport_Injury_Dataset
    WHERE Age IS NOT NULL;

    PRINT '>> Done! Rows: ' + CAST(@@ROWCOUNT AS VARCHAR);
END;
GO
/****** Object:  StoredProcedure [silver].[load_injury_data] ******/

-- ============================================
-- SP 2
-- ============================================
CREATE   PROCEDURE [silver].[load_injury_data]
AS
BEGIN
    PRINT '>> Truncating...';
    TRUNCATE TABLE silver.injury_data;

    PRINT '>> Loading...';
        Player_Age, Player_Weight, Player_Height,
        Previous_Injuries, Training_Intensity,
        Recovery_Time, Likelihood_of_Injury
    )
    SELECT
        TRY_CAST(Player_Age AS INT),
        TRY_CAST(Player_Weight AS FLOAT),
        TRY_CAST(Player_Height AS FLOAT),
        TRY_CAST(Previous_Injuries AS INT),
        TRY_CAST(Training_Intensity AS FLOAT),
        TRY_CAST(Recovery_Time AS INT),
        TRY_CAST(Likelihood_of_Injury AS INT)
    FROM bronze.injury_data
    WHERE Player_Age IS NOT NULL;

    PRINT '>> Done! Rows: ' + CAST(@@ROWCOUNT AS VARCHAR);
END;
GO
/****** Object:  StoredProcedure [silver].[load_players_fifa] ******/

-- ============================================
-- SP 3
-- ============================================
CREATE   PROCEDURE [silver].[load_players_fifa]
AS
BEGIN
    PRINT '>> Truncating...';
    TRUNCATE TABLE silver.players_fifa;

    PRINT '>> Loading...';
        ID, Name, FullName, Age, Height, Weight, PhotoUrl,
        Nationality, Overall, Potential, Growth, TotalStats,
        BaseStats, Positions, BestPosition, Club, ValueEUR,
        WageEUR, ReleaseClause, ClubPosition, ContractUntil,
        ClubNumber, ClubJoined, OnLoad, NationalTeam,
        NationalPosition, NationalNumber, PreferredFoot,
        IntReputation, WeakFoot, SkillMoves, AttackingWorkRate,
        DefensiveWorkRate, PaceTotal, ShootingTotal, PassingTotal,
        DribblingTotal, DefendingTotal, PhysicalityTotal,
        Crossing, Finishing, HeadingAccuracy, ShortPassing,
        Volleys, Dribbling, Curve, FKAccuracy, LongPassing,
        BallControl, Acceleration, SprintSpeed, Agility,
        Reactions, Balance, ShotPower, Jumping, Stamina,
        Strength, LongShots, Aggression, Interceptions,
        Positioning, Vision, Penalties, Composure, Marking,
        StandingTackle, SlidingTackle, GKDiving, GKHandling,
        GKKicking, GKPositioning, GKReflexes, STRating,
        LWRating, LFRating, CFRating, RFRating, RWRating,
        CAMRating, LMRating, CMRating, RMRating, LWBRating,
        CDMRating, RWBRating, LBRating, CBRating, RBRating, GKRating
    )
    SELECT
        ID, TRIM(Name), TRIM(FullName),
        TRY_CAST(Age AS INT),
        TRY_CAST(Height AS INT),
        TRY_CAST(Weight AS INT),
        TRIM(PhotoUrl), TRIM(Nationality),
        TRY_CAST(Overall AS INT),
        TRY_CAST(Potential AS INT),
        TRY_CAST(Growth AS INT),
        TRY_CAST(TotalStats AS INT),
        TRY_CAST(BaseStats AS INT),
        TRIM(Positions), TRIM(BestPosition), TRIM(Club),
        TRY_CAST(ValueEUR AS INT),
        TRY_CAST(WageEUR AS INT),
        TRY_CAST(ReleaseClause AS INT),
        TRIM(ClubPosition),
        TRY_CAST(ContractUntil AS INT),
        TRY_CAST(ClubNumber AS INT),
        TRY_CAST(ClubJoined AS INT),
        CASE WHEN OnLoad = 1 THEN 'Yes' ELSE 'No' END,
        TRIM(NationalTeam), TRIM(NationalPosition),
        TRY_CAST(NationalNumber AS INT),
        TRIM(PreferredFoot),
        TRY_CAST(IntReputation AS INT),
        TRY_CAST(WeakFoot AS INT),
        TRY_CAST(SkillMoves AS INT),
        TRIM(AttackingWorkRate), TRIM(DefensiveWorkRate),
        TRY_CAST(PaceTotal AS INT),
        TRY_CAST(ShootingTotal AS INT),
        TRY_CAST(PassingTotal AS INT),
        TRY_CAST(DribblingTotal AS INT),
        TRY_CAST(DefendingTotal AS INT),
        TRY_CAST(PhysicalityTotal AS INT),
        TRY_CAST(Crossing AS INT), TRY_CAST(Finishing AS INT),
        TRY_CAST(HeadingAccuracy AS INT), TRY_CAST(ShortPassing AS INT),
        TRY_CAST(Volleys AS INT), TRY_CAST(Dribbling AS INT),
        TRY_CAST(Curve AS INT), TRY_CAST(FKAccuracy AS INT),
        TRY_CAST(LongPassing AS INT), TRY_CAST(BallControl AS INT),
        TRY_CAST(Acceleration AS INT), TRY_CAST(SprintSpeed AS INT),
        TRY_CAST(Agility AS INT), TRY_CAST(Reactions AS INT),
        TRY_CAST(Balance AS INT), TRY_CAST(ShotPower AS INT),
        TRY_CAST(Jumping AS INT), TRY_CAST(Stamina AS INT),
        TRY_CAST(Strength AS INT), TRY_CAST(LongShots AS INT),
        TRY_CAST(Aggression AS INT), TRY_CAST(Interceptions AS INT),
        TRY_CAST(Positioning AS INT), TRY_CAST(Vision AS INT),
        TRY_CAST(Penalties AS INT), TRY_CAST(Composure AS INT),
        TRY_CAST(Marking AS INT), TRY_CAST(StandingTackle AS INT),
        TRY_CAST(SlidingTackle AS INT), TRY_CAST(GKDiving AS INT),
        TRY_CAST(GKHandling AS INT), TRY_CAST(GKKicking AS INT),
        TRY_CAST(GKPositioning AS INT), TRY_CAST(GKReflexes AS INT),
        TRY_CAST(STRating AS INT), TRY_CAST(LWRating AS INT),
        TRY_CAST(LFRating AS INT), TRY_CAST(CFRating AS INT),
        TRY_CAST(RFRating AS INT), TRY_CAST(RWRating AS INT),
        TRY_CAST(CAMRating AS INT), TRY_CAST(LMRating AS INT),
        TRY_CAST(CMRating AS INT), TRY_CAST(RMRating AS INT),
        TRY_CAST(LWBRating AS INT), TRY_CAST(CDMRating AS INT),
        TRY_CAST(RWBRating AS INT), TRY_CAST(LBRating AS INT),
        TRY_CAST(CBRating AS INT), TRY_CAST(RBRating AS INT),
        TRY_CAST(GKRating AS INT)
    FROM bronze.players_fifa
    WHERE ID IS NOT NULL;

    PRINT '>> Done! Rows: ' + CAST(@@ROWCOUNT AS VARCHAR);
END;
GO
/****** Object:  StoredProcedure [silver].[load_sports_training_dataset] ******/

-- ============================================
-- SP 4
-- ============================================
CREATE   PROCEDURE [silver].[load_sports_training_dataset]
AS
BEGIN
    PRINT '>> Truncating...';
    TRUNCATE TABLE silver.sports_training_dataset;

    PRINT '>> Loading...';
        Athlete_ID, Age, Gender, Sport_Type, Session_ID,
        Date, Session_Duration, Heart_Rate_Avg, Speed_Avg,
        Distance_Covered, Endurance_Score, Technique_Score,
        Performance_Level
    )
    SELECT
        TRY_CAST(Athlete_ID AS INT),
        TRY_CAST(Age AS INT),
        TRIM(Gender),
        TRIM(Sport_Type),
        TRY_CAST(Session_ID AS DECIMAL(18,2)),
        TRY_CAST(Date AS DATE),
        TRY_CAST(Session_Duration AS INT),
        TRY_CAST(Heart_Rate_Avg AS INT),
        TRY_CAST(Speed_Avg AS FLOAT),
        TRY_CAST(Distance_Covered AS INT),
        TRY_CAST(Endurance_Score AS FLOAT),
        TRY_CAST(Technique_Score AS FLOAT),
        TRIM(Performance_Level)
    FROM bronze.sports_training_dataset
    WHERE Athlete_ID IS NOT NULL;

    PRINT '>> Done! Rows: ' + CAST(@@ROWCOUNT AS VARCHAR);
END;
GO
