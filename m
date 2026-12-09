Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840259;
	b=zG2eZAoIH4T6sH/EPh84aklqhT9TffI72Dz4+eSARbmlN1QqSFNBg/1Pi3xsINYgkEgN
	 hbnMj5khy5894/wrZRKdpvJXT+zdipbUI7WWwESbC+XsEVZtuCIB8tkIaIH5jDeqyQ4eO
	 phsqTc/pecb98zAaz5Sx3Iso69tb26h0aNA0jlG3OhNKA3cy4Ukci9JErFm46pJCnWGbZ
	 g3tsnV7mnFZSKS6zT+ZhN/vQWm8/R1iamOErSfuxPXyU6nZWmMF5qVcuyL/h9ekiDpCof
	 Qg6EM4Iqvvr5KfjekWSxfDla7zhN42hsKZxQy3pttNmvNFgjXkuIJqr/4FZ4EDj5Ywg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840259;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:STX-Internal-Secure-Mailhost:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:STX-Hosted-IronPort-Oubound:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OZtlsjW3gA07QN//a1QicJ1wWdICKqI6+EKlA6h6ucw=;
	b=I3q0Z0nYVQUk9daIAFr5oTbDDcFw6QryYALJWBmrcFaJOz2aQBfGVM2ZupouzvkBdtM/
	 NduwwoZoW/hL3oqcaHqgU+3szr9aUIq9AiQq9dcjFtPgyPtRcmlgiKfl3Jw2HhQBBytS/
	 D+oh6KvJJWII90WTe7zZ9FYOsO9wbRMIQp0uXS8uvKTLYypAb1Oc2YJJ20ILQiExR5eBv
	 ZOSPw6d/4VC4D1LZZcGWZTF3WcKjqkqp1OzZ/6SJYfrGwW9cPbA5Ma0yJ4eyyEeiPrGIM
	 74C3SwfpaxsJ0iZjL7zuFxwskGMHSjdqR0nOXgNDoiNnLVxs7IVhk8CQnSZBM5Ml5Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seagate.com;
	spf=pass smtp.mailfrom=seagate.com;
	dkim=pass header.d=seagate.com header.i=@seagate.com header.a=rsa-sha256 header.s=stxiport header.b=YYXQA2qe;
	dkim=pass header.d=seagate.com header.i=@seagate.com header.a=rsa-sha256 header.s=selector1 header.b=ATKc567T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.94
Received: from esa.hc4959-67.iphmx.com (esa.hc4959-67.iphmx.com [216.71.153.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DAB606A31A;
	Wed,  9 Dec 2026 18:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=seagate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seagate.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seagate.com header.i=@seagate.com header.a=rsa-sha256 header.s=stxiport header.b=YYXQA2qe;
	dkim=pass (1024-bit key, unprotected) header.d=seagate.com header.i=@seagate.com header.a=rsa-sha256 header.s=selector1 header.b=ATKc567T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=seagate.com; i=@seagate.com; q=dns/txt; s=stxiport;
  t=1796840260; x=1828376260;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=OZtlsjW3gA07QN//a1QicJ1wWdICKqI6+EKlA6h6ucw=;
  b=YYXQA2qeA/WEeawPPhMRyMH5+Y17wXhqu9iKBka8hDCHSiRWbqqW60aD
   3/0Z7jsOMz5dYvShKpDV0dAVRIF2iezhy92uYxkxoMAfUQulU7BzD6xiT
   ODi1AKIFVYKaGkQe/g9xcFrD9JQpDcJJicgF+MHNglDodv750/qz/uBOZ
   E=;
X-CSE-ConnectionGUID: QF6K2rJcQPyV7cwsBDykNA==
X-CSE-MsgGUID: WxyfJF3WQZea2/nfJLWrCA==
Received: from mail-sn1pr07cu00100.outbound.protection.outlook.com (HELO SN1PR07CU001.outbound.protection.outlook.com) ([40.93.14.96])
  by ob1.hc4959-67.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 10:17:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lw45hrhYrX9hOGJw+sdL05/VfJCteq/dKmXA9YWQAoMC806t4qakYSxLDRKx4axza8TsOoihmNLwAhKhgHlvm1nHzjs0c4CjaYq+qDkBaZpL+O8B82einGtjdekDlHzA4b4S2C6kRltBUCg3lU4x3309KugXLYtAhgPoiXM4LMANWWVg18946hJigEI3lpnJ5XRBOUAGNdBKUsQG4HZis1on5WCL00QKshLOHLb3w1IUkn1ihs0A2s88WMuTyQEFOKdVqhy+lXCSQzZKvfJ2IE+uLG4s/vNPIrJgzRbltTAq0/U2P5I4AjefwNW1zSh1/qb+CfUYKDyjF8NYxmrZhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OZtlsjW3gA07QN//a1QicJ1wWdICKqI6+EKlA6h6ucw=;
 b=kVX5AbTm8w+aJ559bfo5ejoQrcQQp6LajXTOWm1D2U+pXkKpxyLorCB+ld6Lo0NklGIGGELnnerZOCOwu1vK17oCRUPYEbA+CmQ7XTglKX/X+P/OzvSMc0In22wT0zvuZAMrz39/33hQLepX4L1HyTW3aaIu1orCfTYx87n6x2B+8/EwBnYZXP1qGRh5X+RbPyImkhsiR37M0oDUeI3ww4i6lk44rkjSPGeLtsjrOHMrwIIBRcV+edi+mGyOgONiKBi4lbT0zMya9FEhbsMzescGxNGobPCsqsYWneZUfwnOIZv5b/Uw3WW+ZUOO9Gfe2HcK8XTxOnECPpJnVD833w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 134.204.222.52) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=seagate.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=seagate.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seagate.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OZtlsjW3gA07QN//a1QicJ1wWdICKqI6+EKlA6h6ucw=;
 b=ATKc567TvRAkGymcGejDN6U2fZgTuB8+wv4hD4DeEzAC0UUE3FEbf/Et6fZqpRf+jjHPgdZDyE7mH0aYtD1nGl2Rv6UXMqWrtRDx47Klqtx0uhsnSlL0D0Rg3GMrXBpwhW5LNDWGE+zBr/fUGbmXUBph+pB9mTzNv9a7McJn7Fo=
Received: from MN2PR08CA0015.namprd08.prod.outlook.com (2603:10b6:208:239::20)
 by DS6PR20MB935274.namprd20.prod.outlook.com (2603:10b6:8:411::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 18:17:25 +0000
Received: from BN7PEPF0000009C.namprd04.prod.outlook.com
 (2603:10b6:208:239:cafe::82) by MN2PR08CA0015.outlook.office365.com
 (2603:10b6:208:239::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 18:17:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 134.204.222.52) smtp.mailfrom=seagate.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=oreject header.from=seagate.com;
Received: from lcopzesaa001.seagate.com (134.204.222.52) by
 BN7PEPF0000009C.mail.protection.outlook.com (10.167.248.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 18:17:23 +0000
X-CSE-ConnectionGUID: +9M9ZZl5QKG/wb6Ha/tehA==
X-CSE-MsgGUID: 55v5zvC7TyOFyjLOc2q9OQ==
Received: from lcopiesaa01a.seagate.com ([10.230.120.56])
  by lcopzesaa001.seagate.com with ESMTP; 09 Dec 2026 10:19:50 -0800
X-CSE-ConnectionGUID: tQhG7XsmRsm1aUFHSxAnzA==
X-CSE-MsgGUID: lGXYJGCWQ6qn8nBNqayfVA==
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="2366953"
STX-Internal-Secure-Mailhost: TRUE
Received: from nick-desk-ubuntu24.colo.seagate.com ([10.230.88.152])
  by lcopiesaa01a.seagate.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:17:22 -0800
From: Nick Spooner <nicholas.spooner@seagate.com>
To: "Martin K . Petersen" <mkp@kernel.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	linux-ide@vger.kernel.org,
	Nick Spooner <nicholas.spooner@seagate.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: core: Fix cdl_enable sysfs write reporting success on failure
Date: Wed,  9 Dec 2026 11:17:39 -0700
Message-ID: <20261209181739.10532-1-nicholas.spooner@seagate.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009C:EE_|DS6PR20MB935274:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 4e957393-847c-4d60-3f09-08df5620ac5d
STX-Hosted-IronPort-Oubound: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|261021135927099003|261022105027099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261028144727099003|261026140227099003|18002099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	syLJ/Nsx04RIbiuKuvmnGxrHGmX8YYz9NgOxSVof6svx+IC5royjqNLDbwsBIj/oppwKI5ph9ThpwoM9bBNfb9ZzDw0YoVUt0AIZGUAHU4LP2v+LDzs51S8RADrB7+//ykud8/eGnC6+aE21pUPxLL6nihd57U/6bZfyB1yNAnNoQ/Z5C8KS6NN0SfETrhobZIH1VD4E9bxnOXoZ1YiazZQXICVSV+V8qYK84l/v9v8dXP52CprJlL8aQgO0173iWQjCidLWuhMmLsFxWOwvSRwt9AtjBKUa49t4u5+4kLi+nyQQGEnaIrnuSMCCtwITyf6PKkRWMwYw2INygxXZpLBnkSY75UOJOZRkF06m8FevymDYviCn4p+S9rtjzwmZpy8rv+j1hJg4GCUPZxiDANyA071PKcoPX+lt/zV0hK14zTW6sAN6gQDsI8XW8060fk7IguuDaX9XW+bd7RDDlvINFDtkMAnMjBWnhK+pFDJBFNDZ6N49KDS6amZaYPJMP0gX3vJVvoqAyrr3bLLF9AKQCYq2w1j3QsW2IcJy8bUBu6f8abnZNk7xqNuP8Yx5nN+5QTW5Xiob6AnBZzlAfAIcPtggIuFb1Vi1nQ7inR9ccHTlS0ernT5fMKmWo/YZEudaNLuyAJ23hwZFfU/ABci51EKveLdFXqytwW41sQoShuyLpIy1x2f2GN7NgAIab47VxQntSqRptiBDVDHchQ==
X-Forefront-Antispam-Report:
	CIP:134.204.222.52;CTRY:US;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:lcopzesaa001.seagate.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(261021135927099003)(261022105027099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261028144727099003)(261026140227099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7Is5LEUGpRZdWRqSZWiHPIXuMfjq4ixpwXSeuCp/HB0fDIjWO/J5EQNeMCEzMCtdUSZXsEvR8od/R4jKVFG98h7tICg6rhow9+RSPaXv3WFOXRmPaFBmWnsJwz3SOnC90CcdHr3neUVEDQ5pbTQvjnf9QZdyCq4ciSKwkmJgrcyJ2/A8XK5kQipaU65jQFWZBXQsJfi5t3GMSUNWxhGfT0tOtBCENrGmEqvemP72S61Y54YB25bJkRbHlfRZ8H2Mh3p8yf547NwKsvzw4HZI5iLs5hrEX3AgH6rLuiW9AoHE7rLctP9oKifSYjbe6Esthp16tD3w2CyV1cBttcg4zZxa4ufaVIhjdpQt3S2DLk8YLiSqj1LoDrki7m2lblxBzEHVx5hGZ43b3Rqx1IvP/33KLRlPiuJG2RkdLJfMZjFg40lszLPkvfBF5et2LA65
X-Exchange-RoutingPolicyChecked:
	hkfK/FoR6xMCPn/Ucz+Pr97fecupSeS/7+rBH+3YL42Zzy/VWXuUY0KRVyh36PEgnxijpthGjL8e2+mDrQzNKNRrE01G+eivqltpI8DGIbjv+u6Oz/NKS6yTKRsa4JRlKKeyX6/UhEGFqkDpJCYECdFOTi7Nrnrwr31eT6oSHb/1/ZJHWzLdlPXwdkpW0WTIXBXUuv0K0QVXCprEyXzjXQ5vqLGw8nVLrPfdHYXk0SiinEEVZbuZiUpUYBjcjY9es4n6ku5XFQoIP3p2LgfljCvG+gbQTTT8iBfVEYMDOUrc0k80eLfT9ePLEF/jWOhl/6R+zFSqqYIBJmoRUy8U0Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	CKZ8/BgSxCaaaXOMwhjCdo4S9HquvPSyU1PAmZsVBeobYxOZ77PBdWFs29m6gRvpPfbwEtD9TDNterTt0yiJyxpUa7XWivX/+8i5ALhQGdCQDL1Ya2xN0mUP2iOlcMjOpJJfBEBjMdRZe+NP2fMcltGRSwHCDISGoZ21qna7PIgMCVquB4ESrl2rvOR5QBaa3Uho4z1Yj8d0wijN407dMdVn1D7SDmToGfCk9Ab2cYcCnjITk4neTSl6ZgvYMrV/+ktmEBdSbr+3wTDOuG0BPuZ+5aQAk9vN9kjfrXegRfeD1Obvt7/i3hd2G4d4ql7sOYOetSS2ixpp/OZLdK5Auv5TwdGJoL+cFL7e9EHDrpJgRun9HLtU8RyC1DcSOrqRiJk8b/Kp2yLozIzkL+B8n67P04qT7iy3MUguGBCn9LakIQiEo9whj0FY2GiCp4oAXRHSP3eCG2kJyOhknTS34CfbWmRSaxaOT6aVQFahs2j6LqNRkCitBvCJ5OubPeM2lOi9XfU4LR9dn8gbH2u60rd1A381o59c5TPPzAjeTmo2xgZihLkqKRfiuZBCmKE1rieLmFDkOaPO1AfjgEstzSRYJL1gyO6tZYZBRKNRJvpnMwXhvUukpPtTp8imBmTv
X-OriginatorOrg: seagate.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:17:23.7312
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e957393-847c-4d60-3f09-08df5620ac5d
X-MS-Exchange-CrossTenant-Id: d466216a-c643-434a-9c2e-057448c17cbe
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=d466216a-c643-434a-9c2e-057448c17cbe;Ip=[134.204.222.52];Helo=[lcopzesaa001.seagate.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR20MB935274

When the MODE SELECT command issued by scsi_cdl_enable() fails with a SCSI
error, scsi_mode_select() still returns a positive SCSI result value and
scsi_cdl_enable() passes it back to the caller unchanged. The positive SCSI
result ends up being reported to user space as the number of bytes written
since sdev_store_cdl_enable() returns any non-zero value it gets from
scsi_cdl_enable(). Therefore, the write appears to succeed even though the
CDL state of the device was not changed.

For example, attempting to enable CDL on an ATA drive while NCQ priority is
enabled gives a zero shell exit status and no error message:

  # echo 1 > /sys/block/sda/device/ncq_prio_enable
  # echo 1 > /sys/block/sda/device/cdl_enable
  # echo $?
  0
  # cat /sys/block/sda/device/cdl_enable
  0

The failure is only visible in dmesg:

  ata2.00: NCQ priority must be disabled to enable CDL
  sd 1:0:0:0: [1:0:0:0] Sense Key : Illegal Request [current]
  sd 1:0:0:0: [1:0:0:0] Add. Sense: Invalid field in parameter list

Fix this by converting a positive return value of scsi_mode_select() into
-EINVAL in scsi_cdl_enable(). Negative error codes are still returned
unchanged. The only other caller, scsi_cdl_check(), ignores the return
value and is not affected. With this change, the example now fails with
"write error: Invalid argument" and a non-zero exit status.

Fixes: 1b22cfb14142 ("scsi: core: Allow enabling and disabling command duration limits")
Cc: stable@vger.kernel.org
Signed-off-by: Nick Spooner <nicholas.spooner@seagate.com>
---
 drivers/scsi/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
index 05232ab6366f..69a182c8bf42 100644
--- a/drivers/scsi/scsi.c
+++ b/drivers/scsi/scsi.c
@@ -780,7 +780,7 @@ int scsi_cdl_enable(struct scsi_device *sdev, bool enable)
 			if (ret > 0 && scsi_sense_valid(&sshdr))
 				scsi_print_sense_hdr(sdev,
 					dev_name(&sdev->sdev_gendev), &sshdr);
-			return ret;
+			return ret > 0 ? -EINVAL : ret;
 		}
 	}
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

