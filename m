Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915809;
	b=Kz0GeelRowxdCLGHZ6mG84nxte8yMy9rfp+W/tMhySbCn3S4PUBM89ap6wv+1Lyl2ZBB
	 BMbZ+QrEUYnx7qDqZeKZQq9KVXiBHvyCmKSig6aW44/eTIKdQeYnNJvqxv0QneXipcA1x
	 +vXth0u7of/xeAAKnoeIdkvNYXuBD+pjGfFm1jS4+u1Xzse+Th6a2mAjIDbla4N2tIspY
	 RAWChetlD9fZB3J1HyUr4/55aC1TBF+ht7br/e7urjrcBSszrnyoi93+o8/stAvAOMLDj
	 h0s8EbRiiQ0ZqfLBli0GqCutLYnz7YQ4drz9T2eyIfCI1xyHpYr0xhlVzDQ1+PQl36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=hgPQ/TVxgkCgQlHb6DyukLSCj2ssuNfcqS226aFiNa4=;
	b=QtQrRrBDzXy19LAuUFz+9uQoqBN/SsQTbdSEfWS1WLjXYHM1OY8QZjLVE1UHmzvDHY0Q
	 o/Wv5surdMlj6Gk6TQVOg/6Hi9dwSCP8oUhW+jtDN0WAyPRHA2POFzEt9CaAZNBkckEmc
	 fVPLoN1x/VR6BvpqyH2da1pOYru8nZn7KOdeSozDquZeGk9crE/1pGyGL42flWZRXwWN7
	 sXG/6tgUK51aopqNawiZaS5K4o4aYl3YFt4gOqv2SzV51s4KL8e7gC/T0D8S5mpR7dLZY
	 aUurVHj0z9rYL7aUZ/TPwcQAeuQEQelabd6yZPuHoaU68QALF0MJfLRRGr8gi47bdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=PN+ujKh8;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544E9606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=PN+ujKh8
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFbg9009317;
	Thu, 10 Dec 2026 07:16:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=h
	gPQ/TVxgkCgQlHb6DyukLSCj2ssuNfcqS226aFiNa4=; b=PN+ujKh8vPtLz8psS
	0OWqWo2GbP8GgkX9bttNyE7ggfox0x5iV0EPxyEQErko3vmgrNDUC97vW4bRwgjl
	6UXnf7BE7tD3wA06x2lwuZioxZqAix2/XnQpVp5VbcacTJLvX448NF7QSxUulUvF
	9dOif6RimUfcuZOZ+nM3alzoHWBGA6wx256mIdJP02HPvgdB8axKuNYX5YYXQqg0
	m3bWqUQYXvANf68kABIIIi26ItY80SYD78AWp+LiLQeVFN2qYZdiHly5SImFfJQV
	Nhj/5GueSp4Q5z9v9qBGD/s8FRV6Xy290ftT62wcGBX6/YznvusXjTgUhsooR/Oc
	IvXKQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5us4m3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:16:41 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 07:16:40 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 07:16:40 -0800
Received: from stgdev-a5u16.punelab.marvell.com (stgdev-a5u16.punelab.marvell.com [10.31.33.164])
	by maili.marvell.com (Postfix) with ESMTP id 0175D3F705B;
	Thu, 10 Dec 2026 07:16:37 -0800 (PST)
From: Nilesh Javali <njavali@marvell.com>
To: <mkp@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <GR-FC-Storage-Upstream@marvell.com>,
        <emilne@redhat.com>, <jmeneghi@redhat.com>, <hare@suse.com>,
        <loberman@redhat.com>
Subject: [PATCH 03/12] scsi: qla2xxx: Clear FCF_ASYNC_ACTIVE when GNL is skipped
Date: Thu, 10 Dec 2026 20:45:57 +0530
Message-ID: <20261210151606.843445-4-njavali@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXyXyPjkeo9ck2
 4KfHJJVeZn19sb3NL5u1wnh0utI0qW6TmzKfshy7xWUGrOE7+XtlnB9C7fpQR9yLZPUfPFZBICb
 5tfvzj2m/ZX0CXNPqEAAJwHCtEI+SwmQ1AxO00Nr3Xk1fHQJqZ+NQJPyDYlm6YnEH5r7ksjAIqd
 gbUTJzy4qa5CLK5NaLqFiAjD6/sEHiV816AABsldgLpX7sstNAA4feETM8TbO3d4mieiBIP/21B
 J294ozJbn7EyyCXTwstC8BP1kq7OKRVekGcm2+F7Nz1S1H0XfL9KbNLJPhNtAj8bmglWYcp0x6L
 WuI/UjqPr2+6hiXZMsDrWiWJc37odq/HX+uUFQAtQwFaJafH+79MySxaBO62selNAdIk70Z3xb+
 GLtrZOtu62IwU5yVE8FnkI1xeHx99DrtSpTckhqAk2qMZaV24avVvsAfbD4KzIYu6u9dxC2Irh9
 F6VhjmzOyVLLJa1BNtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX8FzPTOYxaGVe
 G1AAQLblq6IfgTkGpJkVuk9lr52vhR/qaEXZye7VTtPvu8hYRMpnMB/s/RczM25D9dWFwt5XaXH
 uOSTBwInkC2bfaz9J7UzZ6laMhuPS3A=
X-Proofpoint-GUID: y1Z9lPBKggDWU863mK1PjSTgQQF_7puI
X-Proofpoint-ORIG-GUID: y1Z9lPBKggDWU863mK1PjSTgQQF_7puI
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ac259 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=M5GUcnROAAAA:8
 a=9B5asVBOZn7aQbxU7YIA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

qla24xx_post_gnl_work() sets FCF_ASYNC_ACTIVE before the work item
runs qla24xx_async_gnl(). If another command already owns
FCF_ASYNC_SENT, returning QLA_SUCCESS skips done and never queues
the port on vha->gnl.fcports. The other completion clears
FCF_ASYNC_SENT only, so FCF_ASYNC_ACTIVE stays set.
qla24xx_fcport_handle_login() and qla2x00_relogin() then defer
login indefinitely.

Drop the lock and goto done, which clears FCF_ASYNC_ACTIVE. Leave
the vha->gnl.sent path alone; that port is already queued and GNL
completion clears both flags.

Cc: stable@vger.kernel.org
Fixes: aef96223c40f ("scsi: qla2xxx: Fix double addition of fcport to gnl.fcport list")
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index d714753b7690..6bc4f415947b 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -1167,7 +1167,7 @@ int qla24xx_async_gnl(struct scsi_qla_host *vha, fc_port_t *fcport)
 	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
 	if (fcport->flags & FCF_ASYNC_SENT) {
 		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
-		return QLA_SUCCESS;
+		goto done;
 	}
 	fcport->flags |= FCF_ASYNC_SENT;
 	qla2x00_set_fcport_disc_state(fcport, DSC_GNL);
-- 
2.52.0

