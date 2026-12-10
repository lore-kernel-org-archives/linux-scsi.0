Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915833;
	b=y+QjwpyumExOXbDJ9im9Xjfxx+0IypqirfUoEXAgiD6AI9lqjv9WnbYA7D4iOC7+P9vZ
	 enBXww0/HEb3Oo9RaqJo5HFu2Lv5Br9tVewpGGorgCYW+JuOGErLAFuq6K8qq8wBnrm8H
	 uCshNwmjF6aATWXOsc8LS2B8xRq9B93nvcUaNYZLP/S4VZbORvQUdb+cedcVYT1jdww1I
	 Cw/083147qnHWswnKy2uhMiU4PIK8sqm4L1eMtVxjHXWV2rnEr/MSyPUIusQmadrsPyh+
	 NZJ07ZjZfuDfIqILt24YXyZyXj/M3ToXVzXtTihGQZZMSnwZdAENramEe+hGUjLhlwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=nozFGQcIodz9dpa/GKH/2Gz0aA0AMtQCVgo+uy6pOvE=;
	b=PSsM96K/Jxqj5lfZHWNGwnjfvUTkmlSzbxYCQSZF70JEVl14NCFZ/b0SgXwdwLs49o2Y
	 Iga04VXEVEMj8NH1HW4TrT/Naf094Vg+9irhUQWdQZb0loA64bETuOsofvaoHEC7R56R/
	 cY0+WafLk94xiGaSFQLxjD9Ow8gXokowZvDi5ngORgisvREXxJrnd8XEMM72P/XyWcGY/
	 dg/7EX8oWwbwKMgGJhXB8unMA9p4Intc6L7OjX2ByygUPsp4Mc5NmgGVlSX3ifUMkJX0b
	 XIwqedoqcv52nrZho3CpYWMBI86nk0/0r/0f4jtv0vbQrxkR4NAg7p9+6Lqbzcm8c0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=bdlY7DBr;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E55F606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E55F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=bdlY7DBr
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8evXQ2743355;
	Thu, 10 Dec 2026 07:17:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=n
	ozFGQcIodz9dpa/GKH/2Gz0aA0AMtQCVgo+uy6pOvE=; b=bdlY7DBrih4NnNM53
	f/8Jee8+ay/mOoVYRAFv6QXhEu1+DFteZ1/9Xkmgzx4HfjF2lONUFEfOSfxd8Z5p
	WXfCbf6AHcDw6GmLNXYgRUweptEc91DogA3+2+Ow7s2CaGThI6lelfAMdycVo8hm
	tcHNCA5zCtpKseNDw5S4dz3nI/uTAggkjKvSyXON880C4eh4qCa+l83bZDBHtPsu
	0IiF7g9TKWZMDtbA/+5vlAZaCMC8yJ4HZViD9bjsYEDXl/jyfnkGG/qQcCEDrnWA
	GL98ib/qSRR08dJr1c8JNdP151rNMMtvLtIzdXewNp0no0ExCCzTzNnpBut8x+3w
	t+JSg==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc1fu1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:17:08 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:17:07 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:17:07 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 4BF323F705B;
	Thu, 10 Dec 2026 07:17:05 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 12/12] scsi: qla2xxx: Update version to 12.00.00.2612b1
Date: Thu, 10 Dec 2026 20:46:06 +0530
Message-ID: <20261210151606.843445-13-njavali@marvell.com>
X-Mailer: git-send-email 2.23.1
In-Reply-To: <20261210151606.843445-1-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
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
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: dvpzcivqkazVF0An-FQnDwwfaK3xSAIR
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1ac274 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=d6pNcW3h3gfQQoDtdDAA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: dvpzcivqkazVF0An-FQnDwwfaK3xSAIR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXykbtZsxZjXST
 Wj9BBMPh0WLNXV7VxqvHI8WmSFCb6KhhhnxLL5Wq/aks8LqM9+7lyMNYo0RRtMh1VdeKjlOrWE3
 /plkU8mxi15TuKHnhAjl8xoqNO7eM5gl4l0ptH0Szm1O5x+p9LCb+hXO4k/cGMHyPHCERnRwM6L
 ecnQr6Ye5h7nmQSXY/magjU9JTU3O1PuPVdgdMLjVI2u4LHX5IrH79k9oPMcPgVj4dJXX9vaV4w
 CWT1moMnSD0MMOQI8zKJMVzNnYIIYnAOqPIJgEL4Ypcsgt7J96oSkcKpAFFi4gGtCIYD1++a9Nw
 R/GqkOPMUjINaCsT2HU7gSUCQwDLOSYCMrWJOwgBsBpyG5LVrH326g3GXL+DL5n2L+xUelZWJfA
 fvsnv643iucPN0Z5ll7j/KhhTrmbAg0DxUzm7+g8qdeafSvW/qRDFeEyu2WZN3hkR0DHt6n7OmY
 9xmX3rijDR7QQpyhAPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX/iuhpyzv1h4Z
 avAamYgEj+EKhNbK8ZO17LgTjhNd10u/WzOyIya5p9RBCnaICUBYZAlR/JnhxDr12G67bc2RpV3
 yUazOlSkOMcUiEZ3d+1Pix663S7GkFY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_version.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_version.h b/drivers/scsi/qla2xxx/qla_version.h
index 0b0c7a3d23b5..439338b2bfd9 100644
--- a/drivers/scsi/qla2xxx/qla_version.h
+++ b/drivers/scsi/qla2xxx/qla_version.h
@@ -6,9 +6,9 @@
 /*
  * Driver version
  */
-#define QLA2XXX_VERSION      "12.00.00.2610b1"
+#define QLA2XXX_VERSION      "12.00.00.2612b1"
 
 #define QLA_DRIVER_MAJOR_VER	12
 #define QLA_DRIVER_MINOR_VER	00
 #define QLA_DRIVER_PATCH_VER	00
-#define QLA_DRIVER_BETA_VER	2610
+#define QLA_DRIVER_BETA_VER	2612
-- 
2.52.0

