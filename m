Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839227;
	b=cPdZ7smbek7oKVBifmVSFeiiAZ6PPC5nxGcs8AGvMtQ+Tbv+3IWFF2k047dSodVllucB
	 3ZqMAQjKJCoSE8TChgxC+R0s2/q24+bE04l5Nvt5C8INaRRLihuXQmLqAuI5JkM9ltUTY
	 XSrfD2KMy4lLCJBHvT2qYibSR6GtSk0MQbUtU+NFq9jGO4V08e/iLmCGUvOxdv6+ernJX
	 A3on08GftQveekjahe7eZCWNrMSL6X6E/tAtrCb8z9aE4HO7sGPzZq8aJxxCd7yz8xchF
	 T8Nuj5FFQmCd2HkMYRu8eDUmCr8n8e4shFzuLx4ielDvMvPdsJsLGSiSoeayUu9tVvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g4EbIH0Rcs4xObOl/yn83PfoHeqFEdTKiaqUHH5Vvw4=;
	b=ljx3E5G8Or3YgX7Q0tvu6n7SuYe5z/XYkAI3FwGl8QYbrCJDO/O9BNZhCPAIIoA+C7hn
	 7pJ9rB0PadffbfefnwfvqJIVXJy+3uJBX2tLVznfZEoV0UtYTVHKyIiRxUqFe13VTQ3KL
	 UXNU3J0ovrWuBqJJEa3e0QWgurMhE2Bc5s2UWRyhEW8BOAwBC8kXA9yg1L0E5tdepPwzv
	 chNadanG8Ffe3VhaMeOPk48EVeNNHUE6pyPs0Z/JbkDv0PbXVDHrIrFS2M2iSFPC+3bmh
	 TEL7NgwskT5U47fJYu4wXRmJR7KWM0FABqij1/IBs+H6PCZL05W4AapHQlUixRD0BcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l37w9q2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA34606A334;
	Mon, 21 Dec 2026 07:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l37w9q2y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839227;
	b=mAnoALxp1sFqsYBlwPBWkIVUnMemZ3+ZW9XcNJ1BtLDYVwLKsbK3LOYg6b+I9os1jCE2
	 9mWcy/cScH78xSRorPXNR5w02zuD1UJDMVYoeuowUjS6N4S+IOsaPiVa5xxNzfAegIlQG
	 QEDYkzlbeiteEZLOxCsAuZrp79cU6v11awakOsE1UPNaL49PboZ7gyRk7kTE0eKydqHOP
	 w5RPU09xFFxvO4LY4swGAkkw2ATH6Q9Fsgig1BvgbpaoY3SCFMzgsfR5IGAvof2fa9LbU
	 aA+6DLBjZu/nrr8nQGEPNnLVxTwF4zv6/smnZwbqi5U/s9HdD3jQaAVqSg+oX95GKlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839227;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g4EbIH0Rcs4xObOl/yn83PfoHeqFEdTKiaqUHH5Vvw4=;
	b=Vq6bnbx1VmehpL+RKK2ZgoWSNin3JrjRP5nAmqCyuSd0tw3sab/CyiAAgKeBmVI07Uow
	 P+iGgXJ30W4BnoEI2eIiEceSmYzpLrc1MZQg0CThhNIoySNaeuEa69F+Db7aySeQLtkO2
	 0ZOt1eupzNRH/dMhxERsYTpZljIDTWEcgSpY05iADQPEabg6vOBqmZ+lTdPuTDC+OtnuR
	 j7/EKLTvdgADe/ayF62zMev5n2ZpX4j8raYllyOhtSH2CZ4zDiaxgFSGPPgqn/bwyark7
	 O85s8OJl2ZdTrp6Z4NjymiMPMD7hY1AkAqFJq1WNfRkqcPMZRzB3T0SMcLtkyltsVjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B43AF1F000D9;
	Mon, 21 Dec 2026 07:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839227;
	bh=g4EbIH0Rcs4xObOl/yn83PfoHeqFEdTKiaqUHH5Vvw4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l37w9q2yjdkCTXgOsTbSLijLFgPkzYxW0ERr9zK0PDSFKBlLPZGuRX5mR+vs+pxbo
	 ACeCNi39caDQyKEr7LsWKn/o8KdQlL8JolF+uQ7fdnVxB+vNJQNjFTR0g5EUNon0vA
	 zf9tgGo9SsLH2cQEs6yv0GWxgXDDHq3xPVE9KbaKS8W2trj4kbrTZeHBSVtce3XYa8
	 QAmXN5O4hTugpBlgxZgGD5YppCuQhbIFuiTKzQlNShJBMuhB38r3Hqm/XWttJufSN5
	 WqAjZOElcoJ1Pf4btj/qyfs1qsruSZiCTB3K6GeP5Qg0olOKT4gaqR+hJD6O9Adz3m
	 OT4GXPlNgxhrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 196E756017;
	Mon, 21 Dec 2026 07:47:06 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:45:59 +0000
Subject: [PATCH] scsi: ufs: core: Stop reading
 dCurrentWriteBoosterBufferSize once it is unsupported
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
Message-Id: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOQQ7CIBBFr9KwdqKAGuJVjAsGpzIuqGGo1jTcX
 dC4fD8vL39VQplJ1GlYVaYnC0+pgd4MKkSfbgR8bazMzhy10Q5wD/Mo8EIwhMFZJOvsQTX/kWn
 k5ds6X34sM94plB7oBnohwOxTiH3quE20FPjXuxRZypTf/VGt9QOzOk1LoQAAAA==
X-Change-ID: 20261218-b4-ufs-wb-2ebc83be3835
To: "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839225; l=2777;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=8OgBr0fHvE+DkebHHFvb1/KFlWFn+KYkSKq2IgBbqEM=;
 b=vjvbJuLZMdCoxrL2jIm0tyDkDKqRPlBWh4z8ob3iIquc0mH9pgv+FsrZstlKwaTbDzSWXtSLL
 R7GEVSPdlU2Bmf+EnGz1imSNAGyivMOx9HXz8UfG13HO5otcDwM+10c
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

With WriteBooster in "preserve user space" mode, ufshcd_wb_need_flush()
reads dCurrentWriteBoosterBufferSize on every runtime suspend. Some
devices do not implement this attribute. Since "scsi: ufs: core:
Fast-abort unsupported Query IDNs" [1], ufshcd_query_attr() returns
-EOPNOTSUPP for it, and every runtime suspend logs an error.

On a Samsung Galaxy Tab S7+ (wManufacturerID 0x01CE, wSpecVersion
0x0310, LU-dedicated WriteBooster) running next-20261218, this logged
240 errors in the first 28 minutes after boot:

  ufshcd-qcom 1d84000.ufshc: ufshcd_wb_curr_buff_threshold_check: dCurWriteBoosterBufferSize read failed -95

dAvailableWriteBoosterBufferSize and bWriteBoosterBufferLifeTimeEst
read without error at the same index.

Remember that the attribute is unsupported, as
ufshcd_set_timestamp_attr() does for the timestamp attribute. Log this
once and return false without reading again. The failed read already
returned false, so the flush decision does not change. Other errors are
still logged.

[1] https://lore.kernel.org/r/20260911024319.1346706-2-stanleyjhu@google.com

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
---
 drivers/ufs/core/ufshcd.c | 8 ++++++++
 include/ufs/ufs.h         | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ff3a2bc49d86..07c200fa69fe 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6567,10 +6567,18 @@ static bool ufshcd_wb_curr_buff_threshold_check(struct ufs_hba *hba,
 	int ret;
 	u8 index;
 
+	if (hba->dev_info.wb_cur_buf_unsupported)
+		return false;
+
 	index = ufshcd_wb_get_query_index(hba);
 	ret = ufshcd_query_attr_retry(hba, UPIU_QUERY_OPCODE_READ_ATTR,
 					      QUERY_ATTR_IDN_CURR_WB_BUFF_SIZE,
 					      index, 0, &cur_buf);
+	if (ret == -EOPNOTSUPP) {
+		dev_info(hba->dev, "dCurWriteBoosterBufferSize is not supported\n");
+		hba->dev_info.wb_cur_buf_unsupported = true;
+		return false;
+	}
 	if (ret) {
 		dev_err(hba->dev, "%s: dCurWriteBoosterBufferSize read failed %d\n",
 			__func__, ret);
diff --git a/include/ufs/ufs.h b/include/ufs/ufs.h
index b0207e694911..823fd6f7620c 100644
--- a/include/ufs/ufs.h
+++ b/include/ufs/ufs.h
@@ -648,6 +648,7 @@ struct ufs_dev_info {
 	u8	wb_dedicated_lu;
 	u8      wb_buffer_type;
 	u16	ext_wb_sup;
+	bool	wb_cur_buf_unsupported;
 
 	bool	b_rpm_dev_flush_capable;
 	u8	b_presrv_uspc_en;

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-ufs-wb-2ebc83be3835

Best regards,
--  
Erik Peterson <emcp@enser.io>


