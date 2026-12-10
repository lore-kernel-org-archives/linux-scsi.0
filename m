Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915832;
	b=d9PKLBtWA/aGWSS4F0vXuX5UUC6H/YUHHmG9BZcjvbVR5vUK2b6jQs5Tt88q+xXfRNHL
	 83YVixr48O93hDhmt20B3ptPo10RDBRGscuMsSW+KAamSGIfM5RqcxgAEf/PIccMm0JY9
	 gICiVRpexhInzm95xIGYA8Ky5OPMxlvXnpaP5WytS25r3ACPp+myyhNoYaXzzuwwUcB7d
	 KZlMruOINpl2FxFnvy9N1JdP0t+qQxvD0ViYYWDEAdTVYlXoejtUw32KGqMzXX+MU7FQG
	 bcsJr9LFjujQcvBpkz5MyxdyBBWZWjAq6QktqnMj/bKGsmAN9E+ihLmcGBRpfnwYR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=LCxP0goyFbIUa0lKvuPXeTOXuBrInNROpHdfNt2gaoQ=;
	b=Czix4wgRHmiPfK1j3qrgvkavYqz0pvKs0UOmVk6LnRI8bDAB7+iPRmWbemsC8Lzzak4j
	 b/QFSAhpW7v6+m6z7lh5Tmoir27bY24gU3qXLcld2y4mqJ5EG66uuksWj0X2AKZ1oYCrq
	 H+DJwXu6QDeCYdIYYGCo0IthTmxSe2I6mcESO98k4VGG/Tg0VB+2om0dbtKDilSzUDQrI
	 8AGHCDzLNnVitntzRPp/vb+DFgiyqoaj4j47O3MZGbSL7pa/0SaBGFBSpNKzvk44M6lpD
	 KYoPBK+nZTCzSfFn/q9TZrKe88lxN578KxW6o90A/9cPq0cVCQngondCU7riMcl+1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=cR9YDh7a;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B07F606A331
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B07F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=cR9YDh7a
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA985eW4107618;
	Thu, 10 Dec 2026 07:17:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=L
	CxP0goyFbIUa0lKvuPXeTOXuBrInNROpHdfNt2gaoQ=; b=cR9YDh7abriuy3fSJ
	w+5HzWZci2ALZC98clXhdX0BxX3sAG9QNju2+eK2+dYmZjhRqp+sm2vZsfLJ40dG
	d/p24ciqF9qvPrz1nfNmrHmjJYZ2uuHXsTMS2gktIlEwrSrJWZkzsGqbtNubBm4p
	FGZPx6o4z7LAEVdmTHnODrN7NdRMsDPXJwaa4ZSTsK/2ArAQP0bwtbaBqe6ufEpD
	lIfMuu5qaX8GpYiGkrf6gxf4zTW/NZZd2Ejv3xUzdf+75K0kn+3XeY1qMeyrLOD3
	3aciu1gIM7CbKPmDdx87tYggs0jw+RCC7SAER2MVuotM4mENVSxYL32FZ93y9wEG
	t8xLg==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jfs6c1f7t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:17:05 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:17:04 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:17:04 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 404503F705B;
	Thu, 10 Dec 2026 07:17:01 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 11/12] scsi: qla2xxx: Fix 29xx BSG request_len against vendor header
Date: Thu, 10 Dec 2026 20:46:05 +0530
Message-ID: <20261210151606.843445-12-njavali@marvell.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXwLFhbqdv1867
 QkqWOkq5SIatymq30jUk9z/CL/22O1def3pWDs88bpvF4RoJMHb2yYG69VHETmjD5CWxXgMQOfQ
 I+Kueo8L4kn+2s5kXhcJFV3BLOgqs8k=
X-Authority-Analysis: v=2.4 cv=WdOZ+EhX c=1 sm=1 tr=0 ts=6b1ac271 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=LpCb70vMYmHtLKJn5hkA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: jLrz-BWANPR3pC_PFB1BQmql_RRIeMJp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX59EeG8v3MYR6
 1c4EekDab/YGEZHBlmEHqB7zLVtG8IGqHOHS4leFRJDXsS38xRW+eWmw+dxfYaO4TJeMWyrGwFk
 J/kvIpING8j86cupiUa8Fg0uhn3QxyBxK8G+zGRCZrGKs4msPcQb+PP8LnGKjATV85TaOI13KkT
 A4MYrzW1voT+zpz6zPtdFhBR8BVI9wCYfg4Jx1W4chUEu7sAVZo6EDCxg3P3I/EfMiIaxDAzwjz
 zwtDVY4t/BY95vyXn+4U8qptictXUwEkFXFv44EDIJb9yv7Q/Qw1AsToaqaKJDOyUQaHmuoLpGt
 cHxo0K1Up2lYdH4HB5/kmiUt05eAQ5ntDOe8/4PSan+ekcqvm9M5/Aeg2uYDGae480sGl15+GVB
 DGeaSthCGxyvmol+vFjyIQjRWVnDUCD0Hmo+w/F66uF3KRvAk2LIJQyvgnkz7l9xfurfqAe9XuG
 cntK/njTtPrUNHZaSTg==
X-Proofpoint-ORIG-GUID: jLrz-BWANPR3pC_PFB1BQmql_RRIeMJp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

FLASH_BLOCK read/write and MPI load/dump overlay a 64-byte payload
at vendor_cmd[2]. The old gate used sizeof(struct fc_bsg_request),
which is 20 bytes because the rqst_data union is sized by
fc_bsg_host_ct, not the 12-byte vendor header (msgcode + vendor_id).
That required 92 bytes and rejected qaucli's 84-byte request
(12 + 2 * u32 + 64).

Dropping the gate lets a short privileged BSG over-read vendor_cmd[2].
Measure from offsetof(vendor_cmd) so the minimum is 84 and both qaucli
and a truncated request are handled correctly. Log the actual
request_len when the gate rejects a short request.

Fixes: 2efa08b894c6 ("scsi: qla2xxx: Add flash block read/write BSG support for 29xx")
Fixes: 514664aa303d ("scsi: qla2xxx: Add BSG MPI firmware load/dump for 29xx")
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_bsg.c | 47 +++++++++++++++++++++++++---------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_bsg.c b/drivers/scsi/qla2xxx/qla_bsg.c
index 19a514a153ae..9028905c55ee 100644
--- a/drivers/scsi/qla2xxx/qla_bsg.c
+++ b/drivers/scsi/qla2xxx/qla_bsg.c
@@ -1592,6 +1592,15 @@ qla2x00_update_optrom(struct bsg_job *bsg_job)
 	return rval;
 }
 
+/* Gate at 84 bytes (12 + 2 * u32 + 64), not sizeof(fc_bsg_request). */
+static bool qla_bsg_vendor_payload_ok(struct bsg_job *bsg_job, size_t payload)
+{
+	return bsg_job->request_len >=
+	       offsetof(struct fc_bsg_request,
+			rqst_data.h_vendor.vendor_cmd) +
+	       2 * sizeof(uint32_t) + payload;
+}
+
 /**
  * qla29xx_bsg_flash_block_read - Read flash block for QLA29XX.
  * @bsg_job: BSG job structure.
@@ -1610,9 +1619,12 @@ static int qla29xx_bsg_flash_block_read(struct bsg_job *bsg_job)
 	uint16_t opts = 0;
 	int rval = 0;
 
-	if (bsg_job->request_len < sizeof(struct fc_bsg_request) +
-	    2 * sizeof(uint32_t) + sizeof(struct qla_block_rw))
+	if (!qla_bsg_vendor_payload_ok(bsg_job, sizeof(struct qla_block_rw))) {
+		ql_log(ql_log_warn, vha, 0x70a5,
+		       "%s: invalid request_len %u, need 84\n",
+		       __func__, bsg_job->request_len);
 		return -EINVAL;
+	}
 
 	brcmd =
 	(struct qla_block_rw *)&bsg_req->rqst_data.h_vendor.vendor_cmd[2];
@@ -1700,9 +1712,12 @@ static int qla29xx_bsg_flash_block_write(struct bsg_job *bsg_job)
 	uint16_t opts = 0;
 	int rval = 0;
 
-	if (bsg_job->request_len < sizeof(struct fc_bsg_request) +
-	    2 * sizeof(uint32_t) + sizeof(struct qla_block_rw))
+	if (!qla_bsg_vendor_payload_ok(bsg_job, sizeof(struct qla_block_rw))) {
+		ql_log(ql_log_warn, vha, 0x70a6,
+		       "%s: invalid request_len %u, need 84\n",
+		       __func__, bsg_job->request_len);
 		return -EINVAL;
+	}
 
 	bwcmd =
 	   (struct qla_block_rw *)&bsg_req->rqst_data.h_vendor.vendor_cmd[2];
@@ -1815,10 +1830,6 @@ static int qla2900_bsg_dump_mpi(struct bsg_job *bsg_job)
 	uint16_t opts = 0;
 	int rval = 0;
 
-	if (bsg_job->request_len < sizeof(struct fc_bsg_request) +
-	    2 * sizeof(uint32_t) + sizeof(struct qla_load_dump_mpi))
-		return -EINVAL;
-
 	if (!IS_QLA29XX(ha)) {
 		ql_log(ql_log_warn, vha, 0x706c,
 		       "%s: MPI dump not supported on this adapter.\n",
@@ -1826,6 +1837,14 @@ static int qla2900_bsg_dump_mpi(struct bsg_job *bsg_job)
 		return -EINVAL;
 	}
 
+	if (!qla_bsg_vendor_payload_ok(bsg_job,
+				       sizeof(struct qla_load_dump_mpi))) {
+		ql_log(ql_log_warn, vha, 0x70a8,
+		       "%s: invalid request_len %u, need 84\n",
+		       __func__, bsg_job->request_len);
+		return -EINVAL;
+	}
+
 	dmcmd =
 	(struct qla_load_dump_mpi *)&bsg_req->rqst_data.h_vendor.vendor_cmd[2];
 
@@ -1893,10 +1912,6 @@ static int qla2900_bsg_load_mpi(struct bsg_job *bsg_job)
 	uint16_t opts = 0;
 	int rval = 0;
 
-	if (bsg_job->request_len < sizeof(struct fc_bsg_request) +
-	    2 * sizeof(uint32_t) + sizeof(struct qla_load_dump_mpi))
-		return -EINVAL;
-
 	if (!IS_QLA29XX(ha)) {
 		ql_log(ql_log_warn, vha, 0x706d,
 		       "%s: MPI load not supported on this adapter.\n",
@@ -1904,6 +1919,14 @@ static int qla2900_bsg_load_mpi(struct bsg_job *bsg_job)
 		return -EINVAL;
 	}
 
+	if (!qla_bsg_vendor_payload_ok(bsg_job,
+				       sizeof(struct qla_load_dump_mpi))) {
+		ql_log(ql_log_warn, vha, 0x70ab,
+		       "%s: invalid request_len %u, need 84\n",
+		       __func__, bsg_job->request_len);
+		return -EINVAL;
+	}
+
 	lmcmd =
 	(struct qla_load_dump_mpi *)&bsg_req->rqst_data.h_vendor.vendor_cmd[2];
 
-- 
2.52.0

