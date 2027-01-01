Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809616;
	b=cUpyWny6gKviH25PdrUEBHBqKJeCIsbjZtNw252J+OtrzV5DAuKsiTMefwJVzPIMui0C
	 uNYoKkZrZ5tBbuaPyQOCJm6zGhjc2c7jyks5VOsFOubQJjL9p4TT7YHNDPnRHOTVRsRhh
	 Y3vXDWhsQPJXnyZEl/+bf0RYDkc/rZ+2nsufmidqxBXYcNKARv8Z9UeQApWRFa1K9dSzo
	 tLXkqBU2YGyTDQ/b79nZIEh8OiY4+D6mdx4rAkMi3/2/ldbqDQZYjImau8JsKIfGsXez/
	 IUppD44xdVOp5hzLnrSwf60uXJxBYhx2BCY1MLBEytn74d2oeKJnwy3hyBTvGAJk1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809616;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LrOJA382uucK5DXgPffzYK2sMZ+nAUEMnwgwdF0FUNY=;
	b=pfn7ra46xRfNPqnNLcwFzjfRHPsPpYpJ6D8zI2D9U4JHZuPoVrqi7957WLHW2SZAVS3R
	 U9gfscVtYef8qYnxOBRXrig/D+v8bhWKKAWwzWZjqIrc/nRlg7BzxZBDedr6lOxVOS4uf
	 NY4JZA0+ye8c27xsa/sucI64SKNR4eUbK/F1cPX/Wb9rxxxHETmVmkeWMHoNq4cROmx3q
	 vyihw52xRwmaCAbj9+PEDUg2MuLz2//pY9U632MiV8tsBOZ7FeaZxdnLP3vlqewSaddGp
	 FDPiwBKIeJQYHLpiEnF2HQNyEqKpIE8I1IC6488ZEAjQGOICiwCEcZhK0X3NUeb0u2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ELRHrUHv;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04EA606A31F;
	Fri,  1 Jan 2027 13:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ELRHrUHv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Lr
	OJA382uucK5DXgPffzYK2sMZ+nAUEMnwgwdF0FUNY=; b=ELRHrUHvgBLVeDokJf
	9EvbkAodbHbTJU3ABWJ1WkiDZihRXVoXOxrFGqjhJXCIvIiI6O3dlP7fsk83Sv2G
	4qO2asW/Z1zQggzjN3QoDfC00EwWCgNAetjAd7E8XJ5YRybcQn3cVXklB+HQF150
	1+MSoFJNAhV4PMLICaC+9kFz0=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXX5z0pzdrd2DzTA--.12143S2;
	Fri, 01 Jan 2027 21:19:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: ketan.mukadam@broadcom.com,
	james.bottomley@hansenpartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: be2iscsi: fix wrong IRQ vector index in beiscsi_init_irqs()
Date: Fri,  1 Jan 2027 21:19:48 +0800
Message-ID: <20270101131948.3169449-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDXX5z0pzdrd2DzTA--.12143S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1DCF4Dur17uryUurW7urg_yoW8Gw4xpF
	WkXw1Yyrn5Jr1I9r4DKw1IqayfJayxJryqkFWjk345uFy5CFyqkr1F9ry29Fy0yFWkCF47
	trnxJFWkK3WqyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYBT5UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hTPIGs3p-TAqAAA3y

In the free_msix_irqs error path of beiscsi_init_irqs(), the unwind
loop iterates with index j from i - 1 down to 0, but passes index i
instead of j to pci_irq_vector().

If kasprintf() or request_irq() fails after vector 0 is registered,
free_irq() is called with the wrong IRQ vector and mismatches the
be_eq[j] dev_id, triggering WARN_ONs in __free_irq() and leaking all
previously registered MSI-X IRQs.

Pass j instead of i to pci_irq_vector() in the unwind loop.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 831488669a33 ("scsi: be2iscsi: switch to pci_alloc_irq_vectors")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/scsi/be2iscsi/be_main.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa8a5..8e4f94c53f16 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -878,7 +878,7 @@ static int beiscsi_init_irqs(struct beiscsi_hba *phba)
 	return 0;
 free_msix_irqs:
 	for (j = i - 1; j >= 0; j--) {
-		free_irq(pci_irq_vector(pcidev, i), &phwi_context->be_eq[j]);
+		free_irq(pci_irq_vector(pcidev, j), &phwi_context->be_eq[j]);
 		kfree(phba->msi_name[j]);
 	}
 	return ret;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

