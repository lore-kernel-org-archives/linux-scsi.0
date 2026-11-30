Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072425;
	b=pzMAzCWFG4wntqwE/tUgzU+LfpPe2VPR5boo5aQyIRufIuTlu68rJLjCWjMv58fKhApc
	 rh4yNZD6KSCi9oC5CtwdPrGpHM8SjhQI693B+fDEtUx3cRdOPyNftVV2gzdRIA4T+CU6i
	 Nc+POdXOKEtbSogPlfndIq+png03AbXhXIWwrPf5UVinpMjoJtNujDb3XqvuejcC62ZLC
	 ihxTVTOXYnva5H2BgJVPAhlU9LAJJv8H4PYQMdTKQiPpC7HKnz0KOsdL3i9NOqS0yCnxQ
	 VAkz9T8eOjoIech4hNVJdPFtFnSkCQ4XSd7rumFyt72IwKF3XUV8yC92JbQkYbH5dJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072425;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	b=Qw8frUFuW/Oxkt72kGGHlEXiiemPXv/rnc0aKj8uspcUkhG3rXScbQkgm3ILUvrp6hhR
	 6ODj71BdnlZtIKS7GR+lRvB23pP/ei1a1J8rbLTUB5salEY4KayJwqSYxL7LISKM/K9tc
	 ByeZWUjLqJo+doq965vcion/B1z9UxWO0HWUOXbZaDRNGMmaMJczQkOi0f8iQ3DQ32eHC
	 hEJ/511PblWSukqG/Es09hN8Uo5ChYqEuJ/aEiNmxlSxCKY1PVt7kbVoN+8wxzrTo3gOY
	 chOcjNg602OTNhH9js1epahb+zsLeukkKfRw0MbHD8olGQWuJoLgJXz3rYEJBuR0PJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oujJ3AJY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C943D606A32A;
	Mon, 30 Nov 2026 21:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oujJ3AJY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072425;
	b=DRqpM12ZVPI1SRBXUz1wHCuHvopCB5Yt2rctemV71MsogkTR5RKqub2C9benDmyUGI/p
	 v4jwGbnM5CwJmXTI+nRdkn0mAXmyfM1rBB/x50Kl7MM4xbEKYrJoBq7uSoQvna9eEndzM
	 HlvCgkpaVJLDEHpZ+m08dL5vhkFdtCGbE7RhVFLjd7F8tJsey024+XDRhXeaF1vFQrMsP
	 +RqDxhZaM4v8LhqT3T84GzzRUr4XWg/qvhxgxAMpx2GfQ8/YgrcYmMkULgjss9KqZF+Po
	 +h//1D8lP2gKojbTP+jSG6deqSxEV/avGp6FEMMVdvzS5/SN5dGGdYSXXK6ikfBdMlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072425;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	b=Anu8cH6ISB9vvKQ+lOWjcnLe9aDjrVqn62g8DE7la5THMfsmZpD1g3d0rPutNWsjAYaN
	 DbicdBPMjXRKt7qo8VU8dpmniGhbtmtkPzw9e1E56dy+jyH4IKqe3TjWc76bdvZHYQt3z
	 KnPQ9kYgNqQv110UFJ+dYLPcCVnEdur/dyUvYG9H0iDL7O76di3vKgtvzagpTxkaFsUSr
	 hRSw12ZnCut/K7wpt9QDox5EeWrQlJpJYzqo/rHez3AjtLgyAcwTmCBGxwFQ9LiADcMZ4
	 njZKRl9v4oR4eYlpYj2ZEJ5FF6sS4Cbez51sPghQrR8IE9inmsVWxSvjA9T+dIk7dsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 392041F00919;
	Mon, 30 Nov 2026 21:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072425;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oujJ3AJYrC+WxcpWoyLct7qP89Gaaj8gSEYNqbZ6pccgrq6svlFy1IgQ9Greq3XFc
	 FzLpdDXzRq+WRPTsr3Ufun8ijGTLYMku5x2r/AjXNRcIZrd/ipjwyRuVs135i1PgV7
	 yOHoChs2DGJJbWvhPo9revFOv8+9i5jtsCrFerOPehM48KiuSADX4pHz6z36MqU3ZW
	 v0tZdLQ6V3ZUmiEInj6yDTFdpg4D6+uenHpaJP+TJUCHvV73mq7mmT87VlXcaJtnHu
	 xsQ+h6/XB45ix97kWNRo395+o50lP6lS+jQpgRRF4/AqwQHPOldbf8CrtBhgeOmoHx
	 vWUH3I2srDAIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43B1C4EA0E;
	Mon, 30 Nov 2026 21:00:05 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:09 -0600
Subject: [PATCH v20 08/13] scsi: ibmvfc: add FPIN extended flag and async
 sub-CRQ queue handle
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-ibmvfc-fpin-support-v20-8-50beb6e4b62a@linux.ibm.com>
References: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
In-Reply-To: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Tyrel Datwyler <tyreld@linux.ibm.com>, 
 Brian King <brking@linux.vnet.ibm.com>, Brian King <brking@linux.ibm.com>
Cc: linux-scsi@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Dave Marquardt <davemarq@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=1878;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=ExqixlvvA86lyXEcBnXxlhcM+a5JReZNm1VDambrNMU=;
 b=g1hKWV5/pJnbjFVESU3UJvv/vYwu7E3PwwKoa6XCXdnMB5dxa3rVSgD//jnWnmo1w2J5Nsu9e
 N4BNpQIDZtJA4o2b8gqM/+a1AqT9EqRJ4c5+zn9e0FqPiKKsQrib+HJ
X-Developer-Key: i=davemarq@linux.ibm.com; a=ed25519;
 pk=vy0/nfobrje6EqZxuyw6a3ZstytG8WK2vf5Y3xtGrEg=
X-Endpoint-Received: by B4 Relay for davemarq@linux.ibm.com/20260216 with
 auth_id=689
X-Original-From: Dave Marquardt <davemarq@linux.ibm.com>
Reply-To: davemarq@linux.ibm.com
Content-Transfer-Encoding: 7bit

From: Dave Marquardt <davemarq@linux.ibm.com>

Add IBMVFC_ASYNC_IS_FPIN_EXT flag bit (0x02) to ibmvfc_async_sub_crq.flags
to distinguish extended FPIN events from standard ones.

Add async_scrqs field of type ibmvfc_channels to ibmvfc_host to hold the
channel set for the asynchronous sub-CRQ, alongside the existing scsi_scrqs
and nvme_scrqs channels. This uses the same ibmvfc_channels infrastructure
as the SCSI and NVMe channel queues.

Add IBMVFC_ASYNC_SUB_CRQ_FMT to enum ibmvfc_msg_fmt and a corresponding
async_scrq pointer to union ibmvfc_msgs to support the new async sub-CRQ
message format.

Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
Signed-off-by: Tyrel Datwyler <tyreld@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc.h b/drivers/scsi/ibmvscsi/ibmvfc.h
index 3fffd2db8ef5..2ecd60138d58 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc.h
+++ b/drivers/scsi/ibmvscsi/ibmvfc.h
@@ -773,6 +773,7 @@ struct ibmvfc_async_sub_crq {
 	volatile u8 valid;
 	u8 flags;
 #define IBMVFC_ASYNC_ID_IS_ASSOC_ID	0x01
+#define IBMVFC_ASYNC_IS_FPIN_EXT	0x02
 	u8 link_state;
 	u8 fpin_status;
 	__be16 event;
@@ -893,6 +894,7 @@ enum ibmvfc_msg_fmt {
 	IBMVFC_CRQ_FMT = 0,
 	IBMVFC_ASYNC_FMT,
 	IBMVFC_SUB_CRQ_FMT,
+	IBMVFC_ASYNC_SUB_CRQ_FMT,
 };
 
 union ibmvfc_msgs {
@@ -900,6 +902,7 @@ union ibmvfc_msgs {
 	struct ibmvfc_crq *crq;
 	struct ibmvfc_async_crq *async;
 	struct ibmvfc_sub_crq *scrq;
+	struct ibmvfc_async_sub_crq *async_scrq;
 };
 
 struct ibmvfc_queue {
@@ -992,6 +995,7 @@ struct ibmvfc_host {
 	struct ibmvfc_queue async_crq;
 	struct ibmvfc_channels scsi_scrqs;
 	struct ibmvfc_channels nvme_scrqs;
+	struct ibmvfc_channels async_scrqs;
 	struct ibmvfc_npiv_login login_info;
 	union ibmvfc_npiv_login_data *login_buf;
 	dma_addr_t login_buf_dma;

-- 
2.56.1


