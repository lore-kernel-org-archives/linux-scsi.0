Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232548;
	b=hvmHHue9QuzxbvP8X5filQ9MEBg6eps1/4cxDe/UnaqVYZYdNYB6B2J5O6+txLqx8yNL
	 OIRTAt6oNVWjdvKQRqWm4E12WhA5G1eA+gH4cFza2fkCc7CDyuCUcxHA2TcK4Rz4qDmcB
	 enjWVh1GiVonWohscSKbJ4MbBLvLaYQqC7yhy+I/dQ5wucPeNgyIwW0tOOsQjOi2adS46
	 bd+k6Sai5lPtQIRovFIqJKQL80vDj0oAiUKSmzQRZfkswQSjnUqEnqGouxSuis70Eecoi
	 nwZZmt56+nOlvd2zwnpF1YU4EWXvQbT1tceI3DYA7koY3PDNUEot2/ee1sADFrIfk4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232548;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	b=RsvNMZEMwb63bbttpb30yWqO+oq7+eX0qFQBzZP9tFxriMkJiLp6u9M6T5N+N7Yf0vzW
	 OA7W5h7Sf0vOdN6ltErQJTB+2O9Yy2zzj2TVZwrh5JyyFMvoIg41HAKjDvzjuffDGGRM6
	 9qLOLw/XG/8e1jZj0Y/gs7sY7vOcJU5AmUAq+lNROvbjkntBnSnVnBt+KK+rF2LkSlgnD
	 bRO2oqY33pvgk73o8ovxNq+agyqX79phDBj92sdMvrDt9AVpRHNKzl6lNWvkAmxpedMLH
	 l3soGe+EJb2mJCXvEg7DE8Djj0c6Nn1Lx4/1maI4Sz81dotz4NoGiLSo/lr42EERJ+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLPrbuBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBA8606A6B9;
	Wed,  2 Dec 2026 17:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLPrbuBd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232548;
	b=y9WFUkb8brlDQ/BFwlfhpdJTbj4EkjR4I55Y9tNBGlp3KrZyamWj9qVk/DalFDNbeA1c
	 nMzgVCj1EtzxqGPWiYL0xuW8d0N5b9WR6nzy0pldBl+tMXuQtz/d28AiY65MyqRbcaTCK
	 9+ri30rMqNEgwUJ6646RpB1u9Do3f7MxesBGMoLtQN0lH9X/O16gDqOfoTOLeqaPsEpoJ
	 WUCYDgq7Op3TN0KQW/wFMQ9jlmC+vStwgeIPSgtTiHrYh9TaJ2BizXNJhMWBvwt42W82o
	 m2kfeDcNOOJHryu53pBqxmcOfREVRX+bkPQd5CHxySGDlA41mtH24y3XE+ATPLP431w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232548;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	b=cQ7PZYRxvFWvIYATN5AxuMogmVXOFkpGbZTzyfO8a91SBG40kFpO1BoE9s3eAFQ19oMk
	 F01ZsBctNBKhALkqVyfB602iCR+r3i0h69rwSeNovF69JPxoDy9qh7kA2IdORF/PF+d55
	 /JOoBkowcb2ccAc+fW3os5ydqYfWgSsVlPfLxyFVXdBoPlEtot6VQuhEH4265nezu5CJh
	 84+eCO0GH80/yCDqkLYbnFV/zjSq/+OzDLCVgDPkrzmUN/juPFlDDlX4Cifv8a21ukJDA
	 nMC2bxICmoOcO8U3Ebd4Vq7yDiC89JmQOBKDKLuoSQBCVBVYpnzamgWwfRyCXuuJj1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 257351F00933;
	Wed,  2 Dec 2026 17:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232548;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hLPrbuBdSeBf9fqzwz+N+u0V+UbcEdkf0bIiyEIG4a7DyBAMhQ0tErRpZ9AkYWBFX
	 q5SV+UFk9xnDoKLYvNVjht/tLsZ7NWtIGpiZGcwpp+/VuTvAMzlwyFGgVr8ATtZG5l
	 JtKui0rnPV6uXCJHcI8lUMplZrdccLwHtYn/12+4DD2zqQ8Nw/cA6hULY/F60w7008
	 fR4cZaQWkQUYRXNPSVfojP2r5O2FfyWImm5hRD1ycvA3fm3btjJytQi2IU5YPe0l1/
	 3gIgxhN9FH4LLeM11rfaID9P91mm3LgOrFbjF00kaQp27npcLeDNi6XAm4+otIKW0C
	 hqlamfpLTY2NQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9BEE4F56F;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:29:02 -0600
Subject: [PATCH v21 08/13] scsi: ibmvfc: add FPIN extended flag and async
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
Message-Id: <20261202-ibmvfc-fpin-support-v21-8-f678de2c7bb4@linux.ibm.com>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=1878;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=ExqixlvvA86lyXEcBnXxlhcM+a5JReZNm1VDambrNMU=;
 b=xwxPmjSxjRqhkuTMgmHGbqwti6dlXGUTtdhP9r/TwA1i7g1aEI456NT8vNqkDr//kd5bFdtx2
 k9TtgNfK4VGALK1uGlKTn3x4qy5BZKMzNvEluF3Q4zeRQ2XGAkiLJ6m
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


