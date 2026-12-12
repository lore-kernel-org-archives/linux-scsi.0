Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072915;
	b=ieQ5xzxdW2/Cziv8Gy1/+0BsckxYQZpPyLMWu3FJczriE14OTLAXUnyIjF2h6/9HeuZ2
	 D/A9/YK2VMS/YqZWwM1W7ZsfoB2qynQJn4RVrtibxLn0Yl/q7nNXoSLDtH2mF9IeAhcVY
	 exVHMU8rXywyEeGmUFJTzwkq63z2sKiDmG2nhpQ64KjezDU4vl3rUdnwj5cV3FU2e4U++
	 GyjpPrRoKir3Cm29lXcsXB2KMH+hFUHixEukgCFV32pmsf0E2f2kyWlab3hUPiaQemXYd
	 GQNgasfu2bSBXa4qGavPavRUdzIFNouK0HEzvmHpLV4km/RzaB+BID1IhG5R1cbBLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072915;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KBz1NPHnGQelQLdEw5hhBIl+6fjxi5BBW3w/NoflJ84=;
	b=C//hfzYyleF59U8f9jZKs4Uvmc82UdCgB+MOLhBeW1c4+PtyPOZVCKHsB9CoTSbwIgkf
	 2XfzxNXLRWvxHSiqbL6V/8fdD75UwHfQBW3G0lv8PZmIb4IE1Fr1bgS7OARQW9qt+qmI8
	 3ivgksVtYliEZpMD+9gFYcX3Sw3xQ01eM+pHxnsyW8BbhJG+Cak5axyYY6682ovlNBE+S
	 sQWfuTgTzy5zBI7ZRnfdDtha2RZG3Du3V97gCjxo1wp+KxnheFnnSJPBBkI2K/QyU8VSe
	 jHJ2AEI04CPRqJY6zJEqgNh3jM81nXquWH9SesFQAHIzmxLaaQcwB/e41REE/gz8XKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WU0R9xpG;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25463606A31A;
	Sat, 12 Dec 2026 10:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25463606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WU0R9xpG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KB
	z1NPHnGQelQLdEw5hhBIl+6fjxi5BBW3w/NoflJ84=; b=WU0R9xpGhdM6VU79YU
	mNnm4Ul+Y8oEkALitjoBvYxP4LyQaMuYU5Oo3NdhQAF9QTjTTHGKNSBY/tdtA7kV
	97IC5oK+dXgVbh/I+JWMXTXm2SqTcA84aqSPYjP3eH3Qf0RKiBrYdztAxt9wUR/M
	lEY87NPWTNqmy9Dqh09PzgxW4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3Rx77Jx1rjXvVOQ--.8413S3;
	Sat, 12 Dec 2026 18:54:52 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Hannes Reinecke <hare@kernel.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] scsi: myrb: disable and free IRQ before unmapping in myrb_cleanup()
Date: Sat, 12 Dec 2026 18:54:50 +0800
Message-ID: <20261212105450.82961-2-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212105450.82961-1-junlin_0118@163.com>
References: <20261212105450.82961-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD3Rx77Jx1rjXvVOQ--.8413S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr15AF45tr1fuFWfZF1DZFb_yoW8Xr1kpF
	WfWayYkw4xXr129wsrJw18CFy5Aay5Cr9YkrWFq3Z3KF1YyFyYya4IyF9FqF93tr97AF47
	trn5Z3W8Cr18AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jEpBfUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9xwrvmsdJ-yeJQAA3o

myrb_cleanup() frees DMA mailboxes via myrb_unmap() and unmaps MMIO via
iounmap() before calling free_irq(cb->irq, cb). An in-flight interrupt
handler during probe failure or device removal can dereference freed DMA
buffers or unmapped registers.

Disable interrupts and call free_irq() before myrb_unmap() and
iounmap().

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: 081ff398c56c ("scsi: myrb: Add Mylex RAID controller (block interface)")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/scsi/myrb.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/myrb.c b/drivers/scsi/myrb.c
index 95df6e534..e219779c3 100644
--- a/drivers/scsi/myrb.c
+++ b/drivers/scsi/myrb.c
@@ -1236,16 +1236,16 @@ static void myrb_cleanup(struct myrb_hba *cb)
 {
 	struct pci_dev *pdev = cb->pdev;
 
+	if (cb->mmio_base && cb->disable_intr)
+		cb->disable_intr(cb->io_base);
+	if (cb->irq)
+		free_irq(cb->irq, cb);
+
 	/* Free the memory mailbox, status, and related structures */
 	myrb_unmap(cb);
 
-	if (cb->mmio_base) {
-		if (cb->disable_intr)
-			cb->disable_intr(cb->io_base);
+	if (cb->mmio_base)
 		iounmap(cb->mmio_base);
-	}
-	if (cb->irq)
-		free_irq(cb->irq, cb);
 	if (cb->io_addr)
 		release_region(cb->io_addr, 0x80);
 	pci_set_drvdata(pdev, NULL);
-- 
2.43.0

