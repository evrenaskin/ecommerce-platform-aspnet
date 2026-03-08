USE [master]
GO

-- Drop database if it exists to easily recreate it
IF DB_ID('Sahidencom') IS NOT NULL
BEGIN
    ALTER DATABASE [Sahidencom] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [Sahidencom];
END
GO

-- Create database with default file paths
CREATE DATABASE [Sahidencom]
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO

ALTER DATABASE [Sahidencom] SET COMPATIBILITY_LEVEL = 160
GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Sahidencom].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO

ALTER DATABASE [Sahidencom] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [Sahidencom] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [Sahidencom] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [Sahidencom] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [Sahidencom] SET ARITHABORT OFF 
GO
ALTER DATABASE [Sahidencom] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [Sahidencom] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [Sahidencom] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [Sahidencom] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [Sahidencom] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [Sahidencom] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [Sahidencom] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [Sahidencom] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [Sahidencom] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [Sahidencom] SET  DISABLE_BROKER 
GO
ALTER DATABASE [Sahidencom] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [Sahidencom] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [Sahidencom] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [Sahidencom] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [Sahidencom] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [Sahidencom] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [Sahidencom] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [Sahidencom] SET RECOVERY FULL 
GO
ALTER DATABASE [Sahidencom] SET  MULTI_USER 
GO
ALTER DATABASE [Sahidencom] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [Sahidencom] SET DB_CHAINING OFF 
GO
ALTER DATABASE [Sahidencom] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [Sahidencom] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [Sahidencom] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [Sahidencom] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
EXEC sys.sp_db_vardecimal_storage_format N'Sahidencom', N'ON'
GO
ALTER DATABASE [Sahidencom] SET QUERY_STORE = ON
GO
ALTER DATABASE [Sahidencom] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO

USE [Sahidencom]
GO

/****** Object:  Table [dbo].[Categories] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categories](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](50) NOT NULL,
	[SubCategoryID] [int] NOT NULL,
 CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/****** Object:  Table [dbo].[Contact] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Contact](
	[ContactID] [int] IDENTITY(1,1) NOT NULL,
	[ContactName] [nvarchar](50) NOT NULL,
	[ContactMail] [nvarchar](100) NOT NULL,
	[ContactSubject] [nvarchar](100) NOT NULL,
	[ContactMessage] [nvarchar](max) NOT NULL,
 CONSTRAINT [PK_TableContact] PRIMARY KEY CLUSTERED 
(
	[ContactID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

/****** Object:  Table [dbo].[Products] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[ProductID] [int] IDENTITY(1,1) NOT NULL,
	[UserID] [int] NOT NULL,
	[CategoryID] [int] NOT NULL,
	[ProductTitle] [nvarchar](100) NOT NULL,
	[ProductPhoto] [nvarchar](max) NULL,
	[ProductDescription] [nvarchar](max) NULL,
	[ProductPrice] [decimal](10, 0) NOT NULL,
	[ProductCreatedAt] [datetime] NULL,
	[ProductConfirmation] [bit] NOT NULL,
 CONSTRAINT [PK__Products__B40CC6EDBE159590] PRIMARY KEY CLUSTERED 
(
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

/****** Object:  Table [dbo].[Users] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserID] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[UserMail] [nvarchar](100) NOT NULL,
	[UserPassword] [nvarchar](64) NOT NULL,
	[UserPhoneNumber] [nvarchar](15) NOT NULL,
	[UserCreatedAt] [datetime] NOT NULL,
	[UserRole] [int] NOT NULL,
 CONSTRAINT [PK__Sellers__7FE3DBA162F63A5B] PRIMARY KEY CLUSTERED 
(
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/* Category Data Insertion */
SET IDENTITY_INSERT [dbo].[Categories] ON 

INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (1, N'Electronics', 0)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (2, N'Fashion', 0)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (3, N'Mobile Phones', 1)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (4, N'Computers', 1)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (5, N'Cameras', 1)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (6, N'Shoes', 2)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (7, N'Clothing', 2)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (8, N'Accessories & Jewelry', 2)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (9, N'Android Phones', 3)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (10, N'Apple iPhones', 3)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (11, N'Laptops', 4)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (12, N'Desktops', 4)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (13, N'Hardware', 4)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (14, N'SLR Cameras', 5)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (15, N'Digital Cameras', 5)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (16, N'Sneakers', 6)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (17, N'Formal Shoes', 6)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (18, N'Sportswear', 7)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (19, N'Formal Wear', 7)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (20, N'Watches', 8)
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [SubCategoryID]) VALUES (21, N'Sunglasses', 8)

SET IDENTITY_INSERT [dbo].[Categories] OFF
GO

/* User Data Insertion */
SET IDENTITY_INSERT [dbo].[Users] ON 

INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (1, N'System', N'Administrator', N'admin@projectdemo.com', N'301790d31381dbc648a366c75189ae602614ca938e8736135250850a74d10914', N'+10000000000', CAST(N'2024-12-26T17:45:41.323' AS DateTime), 1)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (2, N'John', N'Doe', N'johndoe@example.com', N'2725d2bcfac13cc02f042a2cdec42759659c6ec2ab7877065b82a9ebf813cb85', N'+15551234567', CAST(N'2024-12-28T01:16:22.320' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (3, N'Michael', N'Smith', N'msmith.dev@example.com', N'd7697570462f7562b83e81258de0f1e41832e98072e44c36ec8efec46786e24e', N'+15559876543', CAST(N'2024-12-28T01:17:24.200' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (4, N'David', N'Johnson', N'd.johnson@example.com', N'9317824a5a58e32b3eaf2f44ebf0ebff06bc85a0aaa10f08c856cce347bc8ae2', N'+15554567890', CAST(N'2024-12-28T01:17:50.237' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (5, N'James', N'Williams', N'jwilliams88@example.com', N'7f4fdeb9266dd07985291dd0b31361ed2f75bdc371b2cf9f952a87fc69da25bb', N'+15556543210', CAST(N'2024-12-28T01:27:23.390' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (6, N'Robert', N'Brown', N'robert.b@example.com', N'5f395d07369071a505ef926527de2ac53e8c29e103dc63398315bc276224b81a', N'+15553210987', CAST(N'2024-12-28T20:43:54.670' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (9, N'Emily', N'Davis', N'emily.davis@example.com', N'c21c1a4d4f1e71a2f371d4431b92639129dedb0d4674c6c9ef97605bd321040c', N'+15557890123', CAST(N'2024-12-30T14:39:42.407' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (10, N'Christopher', N'Miller', N'chris.m@example.com', N'c1f330d0aff31c1c87403f1e4347bcc21aff7c179908723535f2b31723702525', N'+15552345678', CAST(N'2024-12-30T23:24:12.190' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (11, N'William', N'Wilson', N'wwilson.test@example.com', N'15e2b0d3c33891ebb0f1ef609ec419420c20e320ce94c65fbc8c3312448eb225', N'+15558765432', CAST(N'2025-01-13T14:10:19.343' AS DateTime), 0)
INSERT [dbo].[Users] ([UserID], [FirstName], [LastName], [UserMail], [UserPassword], [UserPhoneNumber], [UserCreatedAt], [UserRole]) VALUES (1011, N'Oliver', N'Taylor', N'oliver.t@example.com', N'301790d31381dbc648a366c75189ae602614ca938e8736135250850a74d10914', N'+15553456789', CAST(N'2025-01-15T18:44:17.500' AS DateTime), 0)

SET IDENTITY_INSERT [dbo].[Users] OFF
GO

/* Product Data Insertion */
SET IDENTITY_INSERT [dbo].[Products] ON 

INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1, 3, 9, N'Samsung Galaxy S24 - Like New', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgZ7rcKeCGNYAKBXJNO_kw585i2T2gzF8xiA&s', N'Used very carefully. No scratches or dents. Works perfectly.', CAST(27500 AS Decimal(10, 0)), CAST(N'2024-12-28T01:24:26.563' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (2, 2, 11, N'Gaming Laptop - 15.6 Inch Display', N'https://www.mersinikincielbilgisayar.com/wp-content/uploads/2024/06/2726excalibur1-jpg-1-530x398.jpg', N'High performance gaming laptop. Minor cosmetic scratch on the case, otherwise in excellent working condition.', CAST(35000 AS Decimal(10, 0)), CAST(N'2024-12-28T15:07:42.060' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (3, 5, 20, N'Rolex Submariner Black Dial Gold 41mm', N'https://www.saatciarif.com/wp-content/uploads/2019/03/PHOTO-2019-03-15-17-37-37-768x1024.jpg', N'Pristine condition. Full set with original box and papers. 1 year of warranty remaining.', CAST(500000 AS Decimal(10, 0)), CAST(N'2024-12-28T16:03:58.740' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (4, 6, 16, N'Men''s Running Sneakers', N'https://i0.shbdn.com/photos/28/70/19/x5_1172287019f0e.jpg', N'Lightly used running shoes. Comes with the original box. US Size 10.', CAST(2500 AS Decimal(10, 0)), CAST(N'2024-12-28T20:46:33.870' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (5, 4, 14, N'Vintage Digital Camera', N'https://img.fruugo.com/product/2/14/1478036142_max.jpg', N'Fully functional digital camera, great for beginners. Clean lens.', CAST(3000 AS Decimal(10, 0)), CAST(N'2024-12-28T22:38:02.390' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1021, 2, 10, N'Apple iPhone 12 - 128GB', N'https://forum.donanimhaber.com/store/b6/c1/5c/b6c15cfa2c952d8af4126be7fdb86db9.jpeg', N'Mint condition. Battery health is at 92%. 16 months warranty left. Price is firm.', CAST(25000 AS Decimal(10, 0)), CAST(N'2024-12-30T14:10:48.900' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1023, 10, 20, N'Seiko Men''s Automatic Watch', N'https://img.joomcdn.net/f1a244c5f29c2009993843ce240ce249ed162a48_original.jpeg', N'High-quality watch. Very clean, no scratches on the glass.', CAST(2000 AS Decimal(10, 0)), CAST(N'2024-12-30T23:25:42.113' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1027, 2, 1, N'Wireless Bluetooth Headphones', N'UrunFoto/headphones_demo.jpg', N'Noise-canceling over-ear headphones. Great battery life and deep bass.', CAST(2000 AS Decimal(10, 0)), CAST(N'2025-01-13T14:06:10.447' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1028, 5, 1, N'Smart Home Assistant Hub', N'UrunFoto/smart_hub.png', N'Control all your smart devices with this central hub. Easy setup.', CAST(2000 AS Decimal(10, 0)), CAST(N'2025-01-13T14:08:31.510' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1029, 5, 1, N'4K Action Camera', N'UrunFoto/action_cam.png', N'Waterproof action camera. Includes helmet mount and accessories kit.', CAST(2500 AS Decimal(10, 0)), CAST(N'2025-01-13T14:42:34.007' AS DateTime), 0)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1030, 2, 1, N'Portable Power Bank 20000mAh', N'UrunFoto/powerbank.png', N'Fast charging portable battery. Can charge a standard phone up to 4 times.', CAST(1200 AS Decimal(10, 0)), CAST(N'2025-01-13T14:45:24.830' AS DateTime), 0)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1031, 2, 11, N'Laptop Cooling Pad Stand', N'UrunFoto/cooling_pad.png', N'Ergonomic cooling stand with dual fans. Suitable for 15 to 17-inch laptops.', CAST(1222 AS Decimal(10, 0)), CAST(N'2025-01-13T14:50:09.897' AS DateTime), 0)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (1032, 3, 21, N'Designer Aviator Sunglasses', N'UrunFoto/gozluk.jpg', N'Classic aviator style, 100% UV protection lenses. Includes leather case.', CAST(2000 AS Decimal(10, 0)), CAST(N'2025-01-13T15:15:20.380' AS DateTime), 1)
INSERT [dbo].[Products] ([ProductID], [UserID], [CategoryID], [ProductTitle], [ProductPhoto], [ProductDescription], [ProductPrice], [ProductCreatedAt], [ProductConfirmation]) VALUES (2026, 1011, 7, N'Men''s Winter Jacket', N'UrunFoto/kislikgiysi1.png', N'Warm and comfortable winter coat. Never worn, tags still attached.', CAST(1500 AS Decimal(10, 0)), CAST(N'2025-01-15T18:45:41.380' AS DateTime), 1)

SET IDENTITY_INSERT [dbo].[Products] OFF
GO

/* Constraints and Foreign Keys */
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [DF__Products__Create__4316F928]  DEFAULT (getdate()) FOR [ProductCreatedAt]
GO
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [DF_Products_Confirmation]  DEFAULT ((0)) FOR [ProductConfirmation]
GO
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [DF__Sellers__Created__37A5467C]  DEFAULT (getdate()) FOR [UserCreatedAt]
GO
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [DF_Users_UserRole]  DEFAULT ((0)) FOR [UserRole]
GO

ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK__Products__Seller__440B1D61] FOREIGN KEY([UserID])
REFERENCES [dbo].[Users] ([UserID])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK__Products__Seller__440B1D61]
GO

ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Categories] FOREIGN KEY([CategoryID])
REFERENCES [dbo].[Categories] ([CategoryID])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Categories]
GO

USE [master]
GO
ALTER DATABASE [Sahidencom] SET  READ_WRITE 
GO