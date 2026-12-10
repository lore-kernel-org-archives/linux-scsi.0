Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915798;
	b=OE8B6ZJZFocQNC6BpNDMhPvvW6Nkt0X5J6HCAvgJn5mRdvu5pCfWEzqs9AqGvEXWrmZR
	 VlyRx0llxHnHcFgbMwdXKJpVR6iEbkDX4DORUioUWBUFmSqj98sTu1VdFtZOdjs+h0uM+
	 o5acxXGyzyPLOYhav/d0DSLG/QI/ONjEj2d9+XEExXs/K1KH7pLEepWkKv6RHqtqv+riB
	 oey6cTPzZWbDRMFNCh7cCWhIKknyCWQa47sgdb5c1zyQpoEtnhz6iMMyIG1xW2Ihbmr7f
	 RqIo5cw6bpbDxMzbwvb9oSIa6Zoc07j9Hh/nOEbztgntM2JMKDmVCaaHf2mH4nBk96w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=cUOcuKZI1oisajxIZExpTTZjqyeSPREAT06PvB5JhHw=;
	b=ZIxohhP3h2OhGlZkvAlcjWmzxAxW+JEXOLRd9TTuKCa2lfR73r0v22A2NAEt6qE0m81c
	 zJzITrg2tKSsS3sJl6mTDLUAzncZpMTNm6osrtWmMCqh9CpZj4lLiK0B8cgmnWYsUUNrQ
	 VYrv34s6zQh8lSQwpHerW54HyPYe7p2CDEMuD5AjQ2OnevyyXI7eD1HfjF+k9eTaXcvcD
	 p5xeJ8JrCLPVFTd5aOeLm874QFPjVkxBlkPzwiPbLipCjI3hs/4uuvOurt6aV9lNwFWwi
	 +IJ+rVPFUMkM5G/PN1ZbSBxtDzfyO+x3oJXA74KyQgAeO8JUu7kxbKa4eWdsrx0h1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=hPl5zRlj;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95181606A327
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95181606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=hPl5zRlj
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8ewN42743398;
	Thu, 10 Dec 2026 07:16:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=cUOcuKZI1oisajxIZExpTTZ
	jqyeSPREAT06PvB5JhHw=; b=hPl5zRljjkYaxXG8dt3JsXAUrCPmu+WSHjM9658
	c2Ml6DjC2L5JCf+Zn0gLXV8ptOu77qFiOMlr1sQOUUP1dx3RDirzrQFeYKYDodjk
	HWOnjZcJ9wBuGyWF9jmiqni8Ny3V5NC+IX8xPKeipbjLrwkCSZDsimqIEdKE28mw
	UJ3al1D6PtZ2/DOLxZFsIpsF5LEMhl8sSrfNiJnqL9R0Wd1kQP2pFJDSoyBqycq0
	kFbTMxaunZ7PlHQMsPO2dB2f6pmG5ieDrnHv0oGMlVwa0euZGE1SSoIdT9V5TbTs
	GdeE8BvrKkrXtFHedq3IiTNZySr+7sPZYA+yRgOgkx4Kbeg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc1fg2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:32 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:31 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:31 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 89AF53F705B;
	Thu, 10 Dec 2026 07:16:28 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 00/12] scsi: qla2xxx: Bug fixes for vport, scan and GNL
Date: Thu, 10 Dec 2026 20:45:54 +0530
Message-ID: <20261210151606.843445-1-njavali@marvell.com>
X-Mailer: git-send-email 2.23.1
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
X-Proofpoint-ORIG-GUID: kM5jS8V9hiFilCQBtHIcFNapWTyU6KAR
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1ac250 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=B2EfqJ0cy5WLCkTfhxoA:9
X-Proofpoint-GUID: kM5jS8V9hiFilCQBtHIcFNapWTyU6KAR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX+ROVhNbkQ1nU
 bqaoVBjN7FovetzqvRT0DuhL1qDjf4SDulxMi0cnvAOgxnFf1Gir8BXnJyo1Wxta4T1lo4/EZHm
 YS9ttW4+4y74K9ScWyWwtV7AzXEFc1nbGpA3TKgSospS+V+Xw+SCJTzRz6UbdHzTt1iqZxPnT9/
 MYWIJwQzUv1RlktaF4BWIvWM2DxVvOg0qP4ry7ryBw82bjoTJ91k+UDs38mFSgOd6sHgO07prPw
 X6JYBC/JHtO381XraiHAz7POby8o7BC/qmzZjd0KZYYLrj4FYY9Plfgp3QExY2/cRIqNVtMpH4a
 OuC8kMzn8E4afxPlSGKbMbb+Xx+M2IzKf8Jm/cNyd2def3Mi7ntoYgipqHXnAc4fVFQe+eTD+6E
 q0IvfQaBTCInzFuXbOE/mEEJDChQY//7MtHJ9A9dT8f9sen4ru1WBfqKIrPlKCLzY0pAAxZxx01
 JWgB/qfVNNZD4wrpsIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX6dbdUsb+K0hG
 q6lnDdvKqa9W5Q3wtWwZ0/fMD+2Gt0FCddIO5pdOt7yZokXgJ/kUUoNAMAO9RXax0vQ9vMnsiYU
 qSV4/Z6zNsPN1+7GuToEGYhlQUDU9OI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

This series collects qla2xxx fixes for NPIV (vport) list walks, fabric
scan state, Get Name List (GNL), and PCI error / ISP abort paths on FWI2
adapters (82xx, 8031, 8044). It closes use-after-free in vp_list
iterators, hard lockups on stale list successors, stuck FCF_ASYNC_ACTIVE,
and fabric-scan SRB / CT DMA leaks found during review and fuzzing.
Also fix 29xx FLASH_BLOCK/MPI BSG request_len.

Thanks,
Nilesh

Nilesh Javali (12):
  scsi: qla2xxx: Refresh tvp in remaining vp_list walkers
  scsi: qla2xxx: Wait out vref_count after deallocate timeout
  scsi: qla2xxx: Clear FCF_ASYNC_ACTIVE when GNL is skipped
  scsi: qla2xxx: Do not requeue a linked GNL fcport
  scsi: qla2xxx: Unmap scan SRBs when alloc_work refuses
  scsi: qla2xxx: Hold SF_SCANNING until fabric scan ends
  scsi: qla2xxx: Skip vports already being deleted
  scsi: qla2xxx: Drop vport vref after reloading tvp
  scsi: qla2xxx: Unlink GNL fcports on PCI error and update
  scsi: qla2xxx: Free fabric scan SRB if defer unmap fails
  scsi: qla2xxx: Fix 29xx BSG request_len against vendor header
  scsi: qla2xxx: Update version to 12.00.00.2612b1

 drivers/scsi/qla2xxx/qla_attr.c    |   1 +
 drivers/scsi/qla2xxx/qla_bsg.c     |  47 +++++++---
 drivers/scsi/qla2xxx/qla_gbl.h     |   2 +
 drivers/scsi/qla2xxx/qla_gs.c      | 116 ++++++++++++++----------
 drivers/scsi/qla2xxx/qla_init.c    | 137 ++++++++++++++++++++++++++---
 drivers/scsi/qla2xxx/qla_mbx.c     |   1 +
 drivers/scsi/qla2xxx/qla_mid.c     |  59 +++++++++----
 drivers/scsi/qla2xxx/qla_os.c      | 124 ++++++++++++++++++++++++--
 drivers/scsi/qla2xxx/qla_target.c  |   2 +
 drivers/scsi/qla2xxx/qla_version.h |   4 +-
 10 files changed, 396 insertions(+), 97 deletions(-)


base-commit: 4ff20abe28d65a0c52f0b280008fcfb93c3ee2b2
-- 
2.52.0

