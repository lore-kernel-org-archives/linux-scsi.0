Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795907138;
	b=VTvzOFDADvwGwnE68b5amo2J4iXEe/lEvB6j5Xpkv/oNGVEd9KsLU3C/5kBrASjHMhge
	 qUtcXKjw3FqF9XEe9tLzpD48xliHdtYCmYe4qQ7A4BaVqWDoW1ilEykEqIQy3qX8vH4+c
	 ORvxv28Ok1eIHiyPFeLSEE3ruGSUrIyWf6G7P6bBQSHOJsRYmYOVrl42uLJPV55G3zvvP
	 hpRrXN8RiLvL2hwwyanx3RyR8nXc8Rs/cbsJ40pnaIfFGJijSiFBH7l8GW5dX0Bm3EHTA
	 Ww9q/rBtresTyMOdkgI9PmfI8rDBGRiODSk3daYHcB/UYtkBxfnwXgY7DIgfL6WjtIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907138;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GUdWDuq5cQoWHFY6pB80KQO/ekiwV5ybddeCrD4OHY=;
	b=PpNsTQVuiSfPIGk1CzqDTU/41omYHZA86DRX9ypUacuO6mrwGp7Q5veArg287+GCFHou
	 28e6YWD/UG/ntPGeoTO56buaYuDa2frE6+r7Uqjp1b8psjoN6L+5PSQc/reF5HcBd7/VF
	 cE1BAmPcxoTEZDFiSdxHev8JkTjiNYHn1Vh61x7bxnYKOOjiPFb5uILU+ZED56Nk+eJ5v
	 JfhuKTx39Ees5s6laZ7VPIX6+3mO2vU9hBT4GWX7cTV1d/ekxm1Y/LFIxb44oVNRpYm4l
	 pWpt9JCgYa45LV1kHxS+al48tTS06/5AWdSD4dySCckK4KdcCOwxFFbjQXYKN4T54xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bM/rFt9g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73349606A329;
	Sat, 28 Nov 2026 23:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM/rFt9g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795907138;
	b=rsidT99P12acyYoXikHmoq0vy+Mm/3o+Hj95RaPvV4U3SbY/+CXz/YzPa6MYV5GlOHrd
	 O5fLuggsvalPi911STDhpiVZXrSuNCJSsKhhH3k8+zqkWv6Qe9y3+3U0fPKaAr5zir+Dt
	 h+OIrluaRPRRqKvyaKZeYuxbhSQd9c/7o892oqP5QaMrCoLsxxqHFYcN54xhbZVOT/p0q
	 RK/4G/Y474Pr03QDXnazvNREVMHWeOaRvzOpdnGZRI0w97unpf7/5L0EFmqzfaiOP34Yg
	 9Z53CJvSPnT0B03sBy3UtiUFHP07NKV3QTWJ1XePfLYcyjZ8IobJ1xhG/Wy2dXvPIKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795907138;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GUdWDuq5cQoWHFY6pB80KQO/ekiwV5ybddeCrD4OHY=;
	b=bMOEwgRRNo+MWWHkOPTiatiJ7qbkwzC0W4sa+KWW9gDTmvPu23srJXnXuuU9naAwK5Xi
	 V77ner7pg5W9EaFog32V9hxVS73LVG9SRdri8Q2yK8m/eXvyxTrMfEZjwi0xX1rbMynyH
	 s8rDvM0gSCej0LgyLrZOwOJ3YHSGQZXDCGTUjNNv0iFiE7KZs8saTvrhq1YFQ5wBpoifF
	 1fdrETSeuwlmiaJL+UkvxOKI+RuhR1EkvVFOMNsONfE88mOeTWDEJzQYbNchjppTeXE/+
	 1rBs3y6x2yp/Gu+M0C1uiMukTNVvOWc4sqC4bnZIpzb2yV/QvDlT7AFV0NLqqOEdP/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BC321F00897;
	Sat, 28 Nov 2026 23:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795907138;
	bh=8GUdWDuq5cQoWHFY6pB80KQO/ekiwV5ybddeCrD4OHY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bM/rFt9gbt0p7bbOsO4bUT9crbkkUtMTgEsfgx9DLdeRPvGxbrAeQ2HHBwQRHK1wj
	 g+TS5WymxpdRrBuvbJg9QzwYWsGge61kZmXe2q9mMdz/YCJ9wgCcEpCqKMa4q5nyZO
	 EWs9Xojms7BjEK49saJ3I4MCXEhiKM1BRRX31wKIAN9Af+8wnNmc6d5dmPKdyW6aDM
	 tFcOK7KZcLyQoKc7Gc6I9BihwaRAcZC2MJVF/ZH2fYkIs1xqiMZ4P7tb47ECwvJfWg
	 bpeBa6ApERvMagePa+44rWR8/eRylKT6pO0zwHBah0IbY8c4FEX3gaYenHo5o1xF+M
	 dpUOZlbq4ZRuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D0E94E295;
	Sat, 28 Nov 2026 23:05:37 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 23:05:37 +0000
Subject: [PATCH] scsi: be2iscsi: fix NULL pointer dereference in
 beiscsi_alloc_mem() error path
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
Message-Id: <20261128-b4-scsi-be2iscsi-null-mem-array-v1-1-82c66b29ab81@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEBeC2sC/yXNSw7CMAyE4atUXmOpiXiVqyAWeQxg1AZkUwSqe
 ndC2c23+WcigwqMDs1EipeY3EuFWzWUrqFcwJKrybd+65zfc1yzJROO8LKMMvY9Dxg4qIYP79o
 EZJc3XeqoVh6Ks7yXh+PpbxvjDen5y9I8fwFdeijmgwAAAA==
X-Change-ID: 20261128-b4-scsi-be2iscsi-null-mem-array-70ceed1d59c9
To: Ketan Mukadam <ketan.mukadam@broadcom.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795907136; l=2728;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=o4M4U8cmy9jdG/RtY28bL+/dmvj2KTtenncObjA1m/Y=;
 b=uwaznkKWeGMmkPOtYUWX1huPL+Be5nFgG0byKMCoplY6DI+MNqRHQDIRvfM3kOXbWx1nW9Gg1
 Px5CWZ/DzUjCclHopY5fIsvsD1Qk2srjcWJjDPYcRWdUjNEIdfbiCDm
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
Reply-To: takano32@gmail.com
Content-Transfer-Encoding: 7bit

From: TAKANO Mitsuhiro <takano32@gmail.com>

In beiscsi_alloc_mem(), both jumps to free_mem occur while the current
mem_descr->mem_array is still NULL and the j DMA fragments allocated for
the current descriptor are stored in mem_arr_orig[0..j-1]. The error path
dereferences mem_descr->mem_array[j - 1] directly, causing a NULL pointer
dereference whenever j > 0, and also skips freeing init_mem[0].mem_array
when unwinding earlier descriptors.

Free the j fragments from mem_arr_orig first, then unwind and free all
previously completed descriptors from i - 1 down to 0.

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_BE2ISCSI=m
(make W=1 drivers/scsi/be2iscsi/be_main.o; 0 warnings) and checked with
scripts/checkpatch.pl --strict. Checked against linux-next (next-20261127)
and lore.kernel.org for duplicates. Not runtime-tested on OneConnect
hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/scsi/be2iscsi/be_main.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa..b420715ea 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -2555,22 +2555,22 @@ static int beiscsi_alloc_mem(struct beiscsi_hba *phba)
 	kfree(mem_arr_orig);
 	return 0;
 free_mem:
-	mem_descr->num_elements = j;
-	while ((i) || (j)) {
+	for (; j > 0; j--) {
+		mem_arr = &mem_arr_orig[j - 1];
+		dma_free_coherent(&phba->pcidev->dev, mem_arr->size,
+				  mem_arr->virtual_address,
+				  (unsigned long)mem_arr->bus_address.u.a64.address);
+	}
+	while (i > 0) {
+		i--;
+		mem_descr--;
 		for (j = mem_descr->num_elements; j > 0; j--) {
-			dma_free_coherent(&phba->pcidev->dev,
-					    mem_descr->mem_array[j - 1].size,
-					    mem_descr->mem_array[j - 1].
-					    virtual_address,
-					    (unsigned long)mem_descr->
-					    mem_array[j - 1].
-					    bus_address.u.a64.address);
-		}
-		if (i) {
-			i--;
-			kfree(mem_descr->mem_array);
-			mem_descr--;
+			mem_arr = &mem_descr->mem_array[j - 1];
+			dma_free_coherent(&phba->pcidev->dev, mem_arr->size,
+					  mem_arr->virtual_address,
+					  (unsigned long)mem_arr->bus_address.u.a64.address);
 		}
+		kfree(mem_descr->mem_array);
 	}
 	kfree(mem_arr_orig);
 	kfree(phba->init_mem);

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-scsi-be2iscsi-null-mem-array-70ceed1d59c9

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


