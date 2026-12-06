Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796516431;
	b=QRXGFI3q9g4CbuLjMUqQ0gMLj203r6+aqPsGQqT4XXIQiILfBJQRXULHwysTWYbFZq3T
	 EutixlikoSTKZhuRSEhNcUo0332fV1cxPAicea6Btr6ImNun8FslQ0c/EOKo3z9rRTWSP
	 8GEBBST62HWrcLnlz11+QRFWweT0TTm8maSOfkYIW0Y9VviPvypvaKJ22giV3wRSy9cLs
	 IuPmB1RBUEjv8acTBSnbaU3KLSUdHXGH+SZvJpgJZM+UHaJmf1Ih1yh4IL4NsbG1Q/hTW
	 +x/gUDiaAL+VDEPG7wQ1uPRrw9Fi6/2NgxPwoLU2Xh5sgA+Cn5EYeoPbOiqTLUGCriQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516431;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=18M9oy0iRTxJZtOVbJwl7SjQWd0use5VTXm1Ne3tp9Y=;
	b=LVRx79EXC3gV4wZV8NDtDUHOoEFhw9f29D0qxQ85xhmFBX43FJcyyhryAF/x69IfGwPQ
	 8BXkM+vta68QFdo2vnu0XW65rUuOrogrK2oZ1gtw7/MU0ij6FSXhzY6zuiqGGLfirz/Ql
	 7HOf1vIwkenXsqhAxsa8SrZg2E0RfZemkS0GrAH4tODkWm6sRbt0FCYy9Ds0aH29bj0BD
	 gA/RDlRidMww8khU9mluvs4f6AJbeeOTIzCn0b7O04S2wA8RIJthVM6xecjsQuNY5oO1d
	 Ib+98TKLNt6e8497fc7mjGsJu3zBdclmrRo08uzgKu3XLkubnqC75ljHSd4u4QlBaBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJEvBgoY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDFC606A31F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 00:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJEvBgoY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796516431;
	b=BPe7viibuKbqy3/Ebzd4EE1Z/Z3E7z9r7ocDepmWD/EsPeDMKughX+NMm5Uzy6QBBwSt
	 8ieRqcUxhrjjf69NdR1aPYlx0H57HU38DlC+CbuXaDG95hZburvSFtg9d21duSeHc8ENs
	 u3WB3V07Y45RwhVF+jqC2mugN5THJ/eA0L5B+r7J2Cp7dS/AnjYZn+j0yeRO1loQlywY4
	 KMjw3CiDABYe/+1KJ0fYAdZf1F5vUqhbfpr/RESDtKrc/hc2wEYmHlXdN1FRK5d5Cyd2h
	 4Zz4k+ZEsgvmTS7d07tGLOCmB0vcM+70wQAPjjK96CnT72pkY4QXDdYrp/AN0EPkapg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796516431;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=18M9oy0iRTxJZtOVbJwl7SjQWd0use5VTXm1Ne3tp9Y=;
	b=XKlNWXmDAM67PWMiIV93yTm7sbX0EYco2GEKTUurrlXixuSmPUCHZQ3RjWhl44V3KVz4
	 yQMOTHT/wj12FkB5YzQw9wBLBIiAYOFLGdhxhzenD075q/bKR3vvp86Y1fN4gfWWyjz1F
	 FyC5T6+NY6Ms/L/O45By4gT07iS279dkgOmg6bjVIOdunhMUGXPurWKkKO8Ch1r1anoDe
	 zidHWD1vvW4eEHo75dESFzhc9xLwS4m7TDu3DYTfS6a2cTm3or4oO4pW8G3KtHXhDGTcl
	 S7FgskmJxjx3XsWsJbhnBQp6JOrKhJDhNQ3XWTRWu/oqhHHY7I61DrDV+uT5dYoPF9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8753A1F0093B;
	Sun,  6 Dec 2026 00:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796516431;
	bh=18M9oy0iRTxJZtOVbJwl7SjQWd0use5VTXm1Ne3tp9Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CJEvBgoYTNey9BlZIs+vcQaIKMIQ0tXL9FSU9L1GEUNyBhP16QeoESBZ5jFlLdQKj
	 6nXaaRDLDqFqT1qIgv0YvAf4ABXM3xB9QvBryUR2L8bG/ZO5XihX5bzeqlwvbN90vX
	 WG1fJjlgYp1tJJG8joK3GsaFQwavzIrjqbBwgOzxqenlnPgGQ/mPi5rFbJn/M3PiEE
	 2QydxZwbwQ8m8SMA6NXR22hWweO+yQpXxU0G1CXlU+FHWQmjmLgmTDsmP5/q+dX25u
	 5A/i5Wy9GdqGSTEQo2Klakwmpcw8d7Fdniwyoo7MHTvicwakjvp2JwPX6Xeah9gFC4
	 IbTNh5ixNWxow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD40B5051B;
	Sun,  6 Dec 2026 00:20:29 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sat, 05 Dec 2026 18:20:30 -0600
Subject: [PATCH] scsi: qla2xxx: Fix inverted nx_pcibase check in probe
 error path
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
Message-Id: <20261205-kbug-l1307-v1-1-55b80ff0d1c6@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAE2qFGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNT3eyk0nTdHENjA3NdC4tkS/NEkzQjIwMLJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAOJN9p9uAAAA
X-Change-ID: 20261205-kbug-l1307-88c97a4f2208
To: Nilesh Javali <njavali@marvell.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: GR-QLogic-Storage-Upstream@marvell.com, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 linux-scsi@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796516429; l=1535;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=PCBGbFVuN0pYdsTgpdyxOTlOuTc3jLlxGTcil8XyYWc=;
 b=fItyedQvBcTDYfMwyJ4zOibdwwXU1jtltmeNHyBCOxmfL5qux8oxVsl98Huo3vcI/GRDjQLWR
 Sj2pP4VtClfCXieJ60EpBW81auz5+/+ZNPOzf5L3TixfSFZtcpkxgG/
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

The probe error path for P3P adapters calls iounmap() on ha->nx_pcibase
only when the pointer is NULL, so the BAR0 mapping is leaked when probe
fails after qla82xx_iospace_config() mapped it, for example when the
doorbell ioremap() fails.

Unmap nx_pcibase when it is set.

Found by a static analysis tool.

Fixes: 0a63ad12e3ef ("[SCSI] qla2xxx: Dont clear drv active on iospace config failure.")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/scsi/qla2xxx/qla_os.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/scsi/qla2xxx/qla_os.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..0d1641bc1050 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -3774,7 +3774,7 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 
 iospace_config_failed:
 	if (IS_P3P_TYPE(ha)) {
-		if (!ha->nx_pcibase)
+		if (ha->nx_pcibase)
 			iounmap((device_reg_t *)ha->nx_pcibase);
 		if (!ql2xdbwr)
 			iounmap((device_reg_t *)ha->nxdb_wr_ptr);

---
base-commit: 0fbf78feb38a18c9eb49f67ad3d3095d11c46295
change-id: 20261205-kbug-l1307-88c97a4f2208

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


