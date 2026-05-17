USE [LotusibBI]
GO

/****** Object:  Table [dbo].[shakhes]    Script Date: 5/16/2026 9:40:38 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[shakhes](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[item_key] [nvarchar](100) NOT NULL,
	[price] [nvarchar](50) NULL,
	[high] [nvarchar](50) NULL,
	[low] [nvarchar](50) NULL,
	[change_amount] [nvarchar](50) NULL,
	[change_percent] [nvarchar](50) NULL,
	[direction] [nvarchar](50) NULL,
	[time_display] [nvarchar](50) NULL,
	[time_english] [nvarchar](50) NULL,
	[time_gregorian] [nvarchar](50) NULL,
	[timestamp] [nvarchar](50) NULL,
	[created_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[shakhes] ADD  DEFAULT (getdate()) FOR [created_at]
GO


