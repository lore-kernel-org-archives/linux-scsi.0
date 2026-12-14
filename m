Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241015;
	b=qkmTie6i7a8xaj8v6ynms7ZgXWlnXmiry+MRNkUpyXA3ttblEqnQ+55tkd01NnoW083H
	 B9GHXLsM6NgeV2RhQuBvMFpClDa97mxhZcKV+D6G///h+8weT+89llY9IeQO8ttc8JtqO
	 W7HmuUO5ZcLeo79tFYz/6DqXJ+UmiGw0yB7qpMR+qmlc8yYrkPkCa9UbLRrg9SlHIRnWa
	 nsLLSmHk6oKzXbQDqnxgCvtH/VRvr7PRjYGl+WQZCHl+7CR0C0TiJD7fjcu/wKULjWXYR
	 1wBi8OL9/VLf7/nnKep5sgWoAtmhtwQ8gkrbh0V1SEOIihHIwNY/QMPJQR8UIluoMYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jqxUSrXP5A8cFZ8TLsZepnG8LoEnKmp8pxOTWbvvWxQ=;
	b=2k/251EnTPsQr+6Cj0hKz/vicX3QgCc/snefMr7Bj0pA1SL71zZINc1hgy0cTdlkBN4w
	 VcUWetudB5qe/4+GaCPKPMK8y5j4Y1EO0XnD91jN2E6yCFnGNWxF9IVL1I8DBCAfp21yR
	 dTH8/Qp5FfSgtAwyx86duPcRgIut1Kjt52Nf4jHG9YtlNHel7CLbp+8b6LDeink4GdBCv
	 hEfUHEcYAVr6xiIk32LRVWZOD59ZIEQ5XicNOsdv2URlHKgLCbJbcbn78lyHNzIOYl/qk
	 Fa/pTUknWmx4N0ajWw/B3VnxXq/xWxyHfbaUS8wQZZShpkOcQdFRZpCmTBPuhRz/YDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rt+lVRL7;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA482606A692;
	Mon, 14 Dec 2026 09:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA482606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rt+lVRL7
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7URf2900768;
	Mon, 14 Dec 2026 09:36:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=jqxUSrXP5A8cFZ8TLsZepnG8LoEnKmp8pxOTWbvvW
	xQ=; b=rt+lVRL75DqWnImQAKCKzdvKOTUGrNTACSteu/R9wWxbRJ9I0txOc07d9
	75VtlKe2uKgqm4iOmZzisLKWnWz5pLJjl901GAtQnvL3f+hpHBCaRRtTG75NsVbw
	bulkIqHkWu+SjoL0oyj6+rx0tnCCBpQrkgZ5+LBXF1xrik3vxrQhQExxPsJYkEV7
	loDwDfHGNxYZBVL6jqaHj5XcC0n2lTvI+ZD135o0GDfmHMZvYJIYNpsnSiImiybW
	Tg1ekO1Z0bEAKG928OZHHCwYXT8lkjv/sG/nnaKJG3rL+BWxvu5CIkWCRzr6i7J8
	DwmG5svKFsJSLsd4EWMCKlGX9Os2A==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw0fc0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:36:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YJqO3630152;
	Mon, 14 Dec 2026 09:36:53 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgc504-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:36:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE9aqRH30868126
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 09:36:52 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5F31A58059;
	Mon, 14 Dec 2026 09:36:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4228458057;
	Mon, 14 Dec 2026 09:36:51 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 09:36:51 +0000 (GMT)
From: M Nikhil <nikh1092@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org,
        linux-scsi@vger.kernel.org
Cc: niharp@linux.ibm.com, pasic@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v17 0/2] zfcp: Use DMA streaming API to map I/O
Date: Mon, 14 Dec 2026 10:36:46 +0100
Message-ID: <20261214093648.144602-1-nikh1092@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fb8b6 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=QliMZSYQSiK-tOi_wWYA:9
X-Proofpoint-ORIG-GUID: LgrV3NiAFZbMCbmYAEQ9eEeSR1CxqiMr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX8xeG2O9Z4G2y
 2BKY9UesTgk3De2hCCCFdt+Q2nn9eytcTKewVwu90OLN5VbyKNg5Tr00LY+2wjPKMoVKQKkkXtS
 VhdTwleUqh9ik5TCF6BD8bFkTkDHnWc=
X-Proofpoint-GUID: LgrV3NiAFZbMCbmYAEQ9eEeSR1CxqiMr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX/I7+MYvllRlq
 EXtcJUVCCtdGhobEIX5ZVCDJFfgl2/bHNUhba409QJvLktDDQrLTveahqAKuk6wQASI/8nkcEBC
 UKELelqpg97dGm85ohZ8pwuIql+ZGw7w0g+lcxiGw5s0PzSD8WO8opmAH2wLB/xgF/9ZnvRsopE
 +zX5ATu2n18+Z388Fu6IINjnH+3lZ+Rfa++LfBZ7rKU5x9peqNp7G6vgFqtbm4XqGFRk0js+RN3
 DOC5hpihRTREe2/0voDBTStFfxmQ/fSUcYIEjQ4SQsxP1wnnnhLZwjauVBseFHNW3P8THuWERH3
 zUEU1PX9cxw7W0zI8ZVzBNP4DDK47lg1jqxD7zb9TnUxOz96Njh+8O49dWbqmaLp4VHggm49twL
 AWjBUZjvJUdvQ44PMR1zDZyjWJWt4aIhYRR5BJUF3yC8ompmBaQXEIIcEDagxbz6Wc3Ju8sy1HQ
 Tv/8/nNyhlUEiefSzQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037

In the existing zFCP driver, virtual addresses are translated directly
into bus (physical addresses) for DMA operations on all I/O buffers
passing from zFCP driver to the device.

Need for using DMA-API in zFCP driver:

In a Secure Execution environment, the host must ensure that device DMA
accesses are restricted to non-guest-private, page-sized memory blocks.
This prevents I/O failures that can occur when a device attempts to
access guest-private memory. Therefore, guest memory pages must be
prepared by the hypervisor before they become accessible to an I/O
device.

To support this requirement, the host Linux kernel must be reliably
informed whenever a memory region becomes eligible for device DMA access
and when that access must be revoked. This information must be
maintained correctly at least at page size granularity. To satisfy these
requirements, all I/O buffers used by the zFCP driver should be mapped
through the DMA API.

DMA API Integration in zFCP:

The zFCP driver is updated to use the DMA streaming API's to map all the
I/O buffers which will be passed to the device.
All zFCP I/O buffers (QTCB, SRB, CT/ELS and SCSI I/O) are represented as
scatter-gather lists and mapped through DMA API using dma_map_sgtable().
Once the DMA transfer is complete, the corresponding mappings are
released using dma_unmap_sgtable().

By routing all device-visible memory through the DMA mapping layer, the
driver ensures that:
1. DMA access is properly authorized before use.
2. DMA is revoked after use.
3. Secure Execution memory restrictions are honored.

---
Changes in v17:

- Resolved merge conflicts and rebased the patchset. This revision
  supersedes the previously circulated v15 versions.
- Keep the SCSI teardown flags out of req->status, whose unlocked writers
  could drop them (second unmap, scsi_done() on a command scsi_eh owns).
- Select reset-affected commands by zfcp_scsi_dev/zfcp_port, not by the FSF
  port/LUN handles, which every reopen reassigns.
- Release a command's mappings before returning to scsi_eh: wait for a
  running shutdown and drain the QDIO completion tasklet (use-after-free).
- Track the stopped channel in adapter->hw_stopped (set after
  qdio_shutdown()) instead of COMMON_RUNNING/QDIOUP, and keep it out of
  adapter->status, which sysfs exports.
- Keep the previous EH verdicts while a shutdown is requested or in progress
  (no needless host reset or sdev offline).
---

M Nikhil (2):
  zfcp: Replace sg-list with sg_table in zfcp_fsf_ct_els structure
  zfcp: Use DMA streaming API to map I/O

 drivers/s390/scsi/zfcp_aux.c  |  15 ++
 drivers/s390/scsi/zfcp_dbf.c  |  16 +-
 drivers/s390/scsi/zfcp_def.h  |  28 +++
 drivers/s390/scsi/zfcp_ext.h  |  14 +-
 drivers/s390/scsi/zfcp_fc.c   |  46 +++--
 drivers/s390/scsi/zfcp_fsf.c  | 339 +++++++++++++++++++++++++++++-----
 drivers/s390/scsi/zfcp_fsf.h  |   9 +-
 drivers/s390/scsi/zfcp_qdio.c |  49 +++--
 drivers/s390/scsi/zfcp_qdio.h |  48 +++--
 drivers/s390/scsi/zfcp_scsi.c | 243 +++++++++++++++++++++---
 10 files changed, 684 insertions(+), 123 deletions(-)

-- 
2.53.0

