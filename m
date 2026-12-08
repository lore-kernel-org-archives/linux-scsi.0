Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740199;
	b=LprHR4VLk6jZsX9bjB8Enp2iZ6OO9dlwfW6m39zfb83oHMbe7A8Jt9YGmvktBL0LJkcL
	 BEErpFv9NCBYP7jUlmRZDxChMLfTvM0tEsaWoqvPxE1Fmlj/RDTlcr6ZOqGAK/Xab8X49
	 hLuY7aIwkIdXmVwL/LH1Gj0/TUbqnvXj2rOvelUJHXpUa3+VKMqpZVLcTg2XFeEuQI0eI
	 yUqkvAYuquXImYYxmEdCskrb1W4u73HrgR/PR8NhpFoZOKxZ0jsMrwGn6CpkieI6ndQbB
	 lbWGiAXvXtzyradAKvKX5NaIK0FAC57yaqb20jY89euoQQhh0hmmqQKa1jafFuRrDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740199;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X5aGX/64cY7KYjlghq+li1jCbOsmYRhvKMeCYHmNVYo=;
	b=ESxEXAfzDMN68KI9OEVKr1k8/0mMwVCl9HrjeJ5SP5VplnlgcB/dZj+Zvg1mZVhEhFz1
	 02iF4wGzlW0ZBXlPzj98pg0wLSiesJf1fQat17lfp3dL/1qCUwDLnDX1U/WoUKpASXO50
	 muIexNw6EL4c1IuukZ0W9I8quIVLBDqDiAqEOqx49PUsjbUrP+JDnosMmz8YZihf6li/W
	 9q2M5zrbFrXEkgQpMssYeurXfTskH8E7C0s4Jx/xrOkgrbd48YtYE6CT5eqHwveGSTb7f
	 djzUWzzeyGNERAx6RxFIino/c/+SaiOAsBHwKkW1HFhbjUTHivEj2zyauZT9Gj0wIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eknD654x;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB6E606A31D;
	Tue,  8 Dec 2026 14:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eknD654x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=X5
	aGX/64cY7KYjlghq+li1jCbOsmYRhvKMeCYHmNVYo=; b=eknD654xUzyKPL6bZj
	XYTS7UoSH02Qfdn6zsZyJzCzl8f5AFptYkvTx3/Z3lPRZwaJweQkYsGkZ4FOdZSR
	0/qklWd87CwiqcJ5uvysMo6+9zXtkqwHzryL/H8l17ozCjwsgq7AXtOsnL3eRgQR
	IVSKC/XFXh6zqDJL3/5A3tCcU=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCH50JAFBhrxmwVKw--.51927S2;
	Tue, 08 Dec 2026 22:29:21 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Nilesh Javali <njavali@marvell.com>,
	GR-QLogic-Storage-Upstream@marvell.com,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: qla2xxx: free sfub DMA buffer in qla28xx_write_flash_data()
Date: Tue,  8 Dec 2026 22:29:18 +0800
Message-ID: <20261208142918.2156625-1-zihengw03@163.com>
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
X-CM-TRANSID:PigvCgCH50JAFBhrxmwVKw--.51927S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr47Wr1rAF4kuF4xGr1UGFg_yoW8WFWUpr
	WxK3W5C3yUtayxZ3srWFyxZFy3u3y5JFyDKFWqgw4rZay5Za4j93ZF934rZFZrZrs7JF1r
	XFnF9rWfWa1UZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jQeOJUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QH1RmsYFEHKYAAA3T

When writing a secure flash region on ISP28xx,
qla28xx_write_flash_data() allocates a coherent DMA buffer for sfub via
dma_alloc_coherent(), but the done cleanup path only frees optrom and
never frees sfub on either success or error paths.

Initialize sfub to NULL and free it with dma_free_coherent() in the done
path when allocated.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 3f006ac342c0 ("scsi: qla2xxx: Secure flash update support for ISP28XX")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/scsi/qla2xxx/qla_sup.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/qla2xxx/qla_sup.c b/drivers/scsi/qla2xxx/qla_sup.c
index 56ef2b4c7..04e284155 100644
--- a/drivers/scsi/qla2xxx/qla_sup.c
+++ b/drivers/scsi/qla2xxx/qla_sup.c
@@ -3393,7 +3393,7 @@ qla28xx_write_flash_data(scsi_qla_host_t *vha, uint32_t *dwptr, uint32_t faddr,
 	void *optrom = NULL;
 	dma_addr_t optrom_dma;
 	int rval, ret;
-	struct secure_flash_update_block *sfub;
+	struct secure_flash_update_block *sfub = NULL;
 	dma_addr_t sfub_dma;
 	uint32_t offset = faddr << 2;
 	uint32_t buf_size_without_sfub = 0;
@@ -3670,6 +3670,11 @@ qla28xx_write_flash_data(scsi_qla_host_t *vha, uint32_t *dwptr, uint32_t faddr,
 	}
 
 done:
+	if (sfub)
+		dma_free_coherent(&ha->pdev->dev,
+				  sizeof(struct secure_flash_update_block),
+				  sfub, sfub_dma);
+
 	if (optrom)
 		dma_free_coherent(&ha->pdev->dev,
 		    OPTROM_BURST_SIZE, optrom, optrom_dma);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

