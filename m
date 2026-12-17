Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503018;
	b=j0t63PAII74WPInT3Lg4z9kVCkcI2/hwSkqGqdSRZxHGFVg9qLgSxRXMM9BSeT/j+IHq
	 ofCDm2p4ivmagh8I6ZjVP7hEFvRAZx1+SAPVqxVEV80HRqXfk3rr9hD5Ljxm46kiYVnKH
	 /VO1TIct5VI0XIKv9yw6v3JIjqMRE73gWTCFXj6jtQ7Z46QgDxY/LggXo3kC4xaussem9
	 iZ8YOwcqLQPHTm58Y3TBtJc1UqC+aCHXjsefVYeFFbgrERb6Ldv3oBydh15Nk8vF9uKwp
	 YNESATbyAfojrUFA3Ud6UW1bVz4N/t8kv2l2+ORYV7wLiYoLAHFWoAz8iJR13Bml8Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503018;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=AB2tUZ4wA7Xcy5SBYtX3sqtMszkvJ8F7UGXl2npH5X8=;
	b=nxV5n9FI4WDb2BsuSpp/Md0t5hLwC1i6kY2pWN75E91T2CkQc3kwaYdYKzBPAUYv1Y2O
	 dxFuv3vn5kLKlGDzmvatijmjZcVt6FMQ4JWifDcPF6ab7Xi0q1LPoy+/AC3+ou1JIPPjA
	 e4ueW+V1YBzv8BDPZSPBiJdrUgCsDPqvILCuL9qsSDjCXny0dVoln0cA/c1g1pp5VxkG+
	 aq47qsfEhca3m/+axxMwIyRAaigQTon6OUuB7WC8nZEdNjBU5wCYGx5Dyh4ItpV+BaP/B
	 z5JJ7SgNIfM3f1cCUsxFsVR0Q0JSbspaOuPDlfh4zMwP9W9cQIBZQMTgvfHeN+/F+qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dxwLN+0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011065.outbound.protection.outlook.com [40.93.194.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391D8606A31D;
	Thu, 17 Dec 2026 10:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dxwLN+0y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nLNRqUFRWvN5LaR9qvJs+MdCyua3xW7bJFh1YyOn08KAtFXTfatnPbKt8Tt32jtFu5jYy0HYnLJjd4LA1Ke/TvGBFpClhLUvHB/kUDKx/M2h3Vyfs0KD4F/Wk650Pp3rCinvzksNVpjNMrhPHk8KNWyziTIMxwymTomK7Ocy5NBjJhzyr4DjCVlJJbtzHw8pBTqNKR9bHUOWwJbWMyYbSkkrlAgvGUq5wJThWn5gilh41YoIQqmD/Lsbp7lwgx05B4UwwvlGUQpKoyZIUvzvjBB+Yuot5iISa6KznPjCjG9KG++kFbLiaavRXpME0q2QhcpIIkFBAaICBZfJ5t7Tzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AB2tUZ4wA7Xcy5SBYtX3sqtMszkvJ8F7UGXl2npH5X8=;
 b=Sl7wq8CensXOQDmew9P7ufVj5lNv1vaR01HT7pBG1tE8Vf28QEe3h+6B9Id4JeN7z5Fz/C6Zc8UllVdWqQJ84UJhnqSdvq03TfV/1xVcdaNvCrLI1FyEpxTlpAgj5FwWUZ4ofeGOjIto6LRslfBUB4Ro1m7iHMqQgipAw2Dust3thUdDYimjGkttMzYkdsE56dmDa4dpjH9NCE98lNRPmNNmAFX2YrEjTy6rT0kAgJcTJPXEUKHSB0Dz3NWwbuMjMabBaRfe1rLJdLwFdMh6W5lyty+xuvSiexKzEUsoykkKqmFq3MydeAxq23EVYGGIOoyufiNK0ChVRsi/eUF5aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AB2tUZ4wA7Xcy5SBYtX3sqtMszkvJ8F7UGXl2npH5X8=;
 b=dxwLN+0yM2FqP8bhEP41JeiyybDXwOdcM/ooEYhdK0jiSvzT3NIRZYsXVxJmwmmMwV1PBCPIZyHX5/OhqJHtRs2DQ7xcn7yBXMFaClyrGG5EEGLfOHAjTizB6MBdREPPrSDuxGEoIIl3RsqMhRV24Xv+8D90Mv0x7TPWxMv4srcyoU4+NNCVkoU1wM8ca9dsNgwEHKmGlqJypeReJCDROurGu1N5cefEzZ0RBjq7bJzKo1SBcz1+FCjSrG1YCo8HxByLxoxQItDYrle6/VqEAAnyn1Slrm1dxks4QUUL1ausTyi0Rrk6giiYsYN9rpbzv7DlJ17A2OxFiTrsZy1WPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SJ5PPF28EF61683.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::98e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 17 Dec
 2026 10:23:33 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 10:23:33 +0000
Date: Thu, 17 Dec 2026 18:23:26 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Dan Carpenter <error27@gmail.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, 
	djbw@kernel.org, karol.wachowski@linux.intel.com, 
	andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, 
	ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev, linux-crypto@vger.kernel.org, 
	qat-linux@intel.com, dmaengine@vger.kernel.org, linux-media@vger.kernel.org, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev, 
	kvm@vger.kernel.org, virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org, 
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO3o_XlreeELoIN@MWDK4CY14F>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
 <ayO0ilvHXE2GxnY9@stanley.mountain>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayO0ilvHXE2GxnY9@stanley.mountain>
X-ClientProxiedBy: KL1PR02CA0028.apcprd02.prod.outlook.com
 (2603:1096:820:d::15) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|SJ5PPF28EF61683:EE_
X-MS-Office365-Filtering-Correlation-Id: 3230e6de-11e5-47c4-6f98-08df5c27cda3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|4143699003|11063799006|261026121527099003|261022075727099003|261022105027099003|261026140227099003|22082099003|18002099003|261028144727099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	b8S3Eub/5mUCH65zR8WuCXTMy+d+g/F+rzhrLh0Fpz7yFV6Z62gy79pBSFFQj65bB8/fwrpp2RV04ZzfKp0kayDP1rbRCjFY08jswkM90nZXCDloFbjf0G0NFLnXsxco7HH0JNksrP5h5i1aN5cu1+Itoq8OmaEJiqVaZLKZ20l1PXok/wmfha6S2/DOxbp3d2fTQ8OOYP3VkZhnr6ePX2o+gZEGL0pGNAYiCII/5gGcjg3BXWG+op1o0XqhOGhSqq715fhQZDAr4r5iz35fGuULP54Vz73lDbX1JCoKYh4IS1JWRlxq6OH3r7sLh0Jzw+ivgHIkO/nW2hXXqxjOUv7s6ntfOb8lskRJNJjl+ewl3wx6yk0bjY88fzlTaujLaxYiQAB29XYLtPkCbOGElzkVuHTMJr0z0PO3dB2lRONkxPAEFzKrtBzsLhXwKxQk0zPmdMffPt2vrJK5lJXDFZoPx4SZ4Wl7BLHDhyuK0sGgXdzLObnP6AmU/h+cSTbgt/83R/79V/nvhZirdJ/C779ZanHCOT2tBRy2C6qoCK6Wl2fbs57xarx7mlUqeGH7I5j6IlANyzQmAuw5IdwDFjFf1NPGt+HRawp9zhOq/d2pw5tKuI+ZmFv/sNbxwyorF9pWlFt/zwBoBGoG8AcTL5oKw0vx46wbuMOlDWMM+9Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?O8xDVyquSQjYGvwgez5MZevcoG39B2Y6t6FQ0x8lYSN0Kdu2LR6Q6mhTT4Fg?=
 =?us-ascii?Q?+CZ5G+Z2Z6YTMPSlP2sSCD7zUFW1ikULnQuavyJcFCzjcx3UvG3St8mv54n5?=
 =?us-ascii?Q?STpHde3xrrIpLXmr3EoIrFFLReddYCRz/whHELmhc0zMlSIuykdi2jFqqBVl?=
 =?us-ascii?Q?0uS+JXNF919IiKbjb303YLgmfsmqV0OJnIMORdlxRXO5QwSrLRHijEjp1aY+?=
 =?us-ascii?Q?4t5mgxcdREmwYS60mg9v6kDSTeNtkRB7DcgfB5Tjkb+xIEdC2k9ryDnJN1a/?=
 =?us-ascii?Q?ROQc2OWd5iEo4rYz+VaydSRmdp90RXkvl3hgv+B99BvJaPfztCnFwKh1ttoO?=
 =?us-ascii?Q?zmmDhEItpn2Bh3T/eQTpd7b1QvBndE4M61rz4I/O8w3wAQiutFRsknmXq0RN?=
 =?us-ascii?Q?1KzUa2sjnQ2xsuJdJWMc5TXX/c7PWFqqR14ThIWwR8D3iBOh1wB8/Jk6Srkh?=
 =?us-ascii?Q?I839ty0x8f4+IIFzBDpUGhFmigCln4NxhUYr7EFSMChKBLNSO/fjeOR8eK90?=
 =?us-ascii?Q?wgcYyawTd8CQhlX/c9NbuZ3lpFp+Zzv9cz2t3sdHHh/AknWdNF7HcyOjAviV?=
 =?us-ascii?Q?4CSK06D4tbPANwkdDlOmZzTwU0esK7Yo5YEs+w7gtpltoSWHmbXZA8F3n4Wn?=
 =?us-ascii?Q?mV/hHyD/8nsuSmHnnvwUNGwPtGz315QKjuE+hnfpHDbzS0UoDDPDNM0VVw43?=
 =?us-ascii?Q?YW1ufClmUsT4Wt9MrnTVR7piA94W+yQ16WGlkwfGADwqeXpju+Dc2y9TxBry?=
 =?us-ascii?Q?u0sJAGyOxthvNskZfLFeDB1pXkR0TihdLuyAH7X4bjEYIrTdIfBJiREwzgpV?=
 =?us-ascii?Q?t7kZhCg2MkIR4iks27amU6PCPqo291VujO3gFI3rpgvLU6QI5kf9tddfcH01?=
 =?us-ascii?Q?Rvm72QJH0os6EvmvFiKe1dJ4O9kdhdR86+fP7u+FijOdfKX472ipZmxLftqg?=
 =?us-ascii?Q?46v8u+xYfeNPWw1ItsMLuJQQkEi/kChRn9Dt7kjZWAP3IZZP1ziHHZ0GIDxa?=
 =?us-ascii?Q?XpqkIuhhT0vh2tJ4RBKtBwU1DrKzhSUZPPjJZAdbr8Y4GFaJxZMvUZi0U/Yz?=
 =?us-ascii?Q?62qbvno01WDzJnc5cqBjOLCtwbt/G7n6sMmTRuRZTKM6Z6grP9bzfaNhcux7?=
 =?us-ascii?Q?hNcIx8Qug8z/kSfocZV4Ssf4AcVZC2cKY2G8FHWSPBkStXfOequTj5ONQmc2?=
 =?us-ascii?Q?TbWafTbNPwefucQZb4aGeiyf/TC8sBYUOPX+fcx2+D9rYwo6kXUKt5chhHW/?=
 =?us-ascii?Q?wRVCurlPwkjR80qvSd+r6CmtAgJ9Ihc6V0/cx8nTdzIfSlvEFVbyKtduEmAI?=
 =?us-ascii?Q?M6HiHzJS2E18wJBmAybQr8kaWA5OAEePAjWHso5ypzQzGsClg7SV3osWcnsH?=
 =?us-ascii?Q?1QSY923Ph2OYULcKJXP8nnNe4rWzwvuAdco1gl8bxYX8hsls4p19hXkWY5os?=
 =?us-ascii?Q?buWQ/0dllTLxmuza8eQJzYmANP3t8/q4bKHy4IUAV0Xkikk2gLCNLjIR6OWO?=
 =?us-ascii?Q?Lo19ZP3fJwiX/hNnav1yr/tchN0knro95dwvukxHDMoqoUkr+W0gE6jeSNfT?=
 =?us-ascii?Q?7npY87C5XaeQTMJbH+hN5wUmYBk8FeDttPM5wTwu8LuNLOVlz8u7dwdZ36/q?=
 =?us-ascii?Q?UcLqosiTSqV6wFEkcqFu1jw2/OSFpSzQFjoBbMExHWaMHkP4AO621cNdcx6Q?=
 =?us-ascii?Q?tNuQf33PBO1OO2vsnXNfcd4NsOrEyP99QC82ge+gMFWZ4hpKGR1uRLwe+ZeO?=
 =?us-ascii?Q?TK5sBcD33Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3230e6de-11e5-47c4-6f98-08df5c27cda3
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:23:33.6354
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FO1Rd6jk/LTzdFKep9kgOv9KprTeSwyXKWTIXmhwfciEDmGhBg9lne0kkCIwo7W1mXwka6+yTbTgR+qRiFNymA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF28EF61683

On Thu, Dec 17, 2026 at 01:08:10PM +0800, Dan Carpenter wrote:
> On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> > A successful reset does not guarantee successful state restoration.
> > Currently, PCI function reset interfaces return only the reset result
> > and may report success even when state restoration fails.
> > 
> > Return the restoration error if the reset succeeded.
> > Preserve reset error even both operation fail.
> 
> It's unclear what the motivation is for this.  Is this part of an
> incoming feature or does it fix a bug for users or is it just a
> correctness issue that doesn't have a known effect for runtime?
> 
> I'm all in favour of correctness fixes, but the commit message
> should be a bit more clear.
> 
> regards,
> dan carpenter
>

Hi Dan,

Thanks for the review,

This was originally intend to fix a bug during my local testing.
I've addressed it explicitly in v1 [1] , throughout the iteration
I found the issue is more generic so I didn't bring it up.

I'll make sure to mention the original bug and motivation in the next
version.

[1]:
https://lore.kernel.org/all/20260929020405.9724-1-icheng@nvidia.com/

Best regards,
Richard Cheng.
 
