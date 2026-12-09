Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778668;
	b=pyKgHJ81AIWybAzAUhBP+UZh79Tzki4QysG2WvH41fqUqSYorw+4zkow7zvx8qnDbPJX
	 Ofq62/KVsMrQdLwHuSQ6mBl4+Vp+0D4IsNJPjJCeyNWDMCUgyoEUXtkRKn79wS9EeRTPx
	 orBtVs4ZY/KqxCZ3fOJjjzBfCiY2TO61JH7yrlhCsBI9WAVyjCP/ZPGQCoZpajnZ6X6zp
	 /uVH0jCM6dFhF061keaXY0+M4Tz4jdv4xYl6bhzwDpVXjShlmTSyzasybf2JyrGJCycnM
	 FHqKzr0DUTKOAWPc0z6qDPRIGyKkO7tlmcVcMQzdupbQ6VMiZVkBWu3ux1lbWnhjt4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778668;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZJbvaKwz4TesIQ87WXjO9zFXRsr6tKidGKKvFjqwRDg=;
	b=NRcStzfjm/lOQ3E7+zDv2vuD/45kuCA5IfGbn93Qwnqa6p7/3OCBh9XqSpcHhh0WacRD
	 vmj3EiXYL7Lb0687l5GcObFjRfbglA1yDwGNMec9wLES0PVCOmukmmtIzcqDqUPpQrfoJ
	 5NQVEemTX5iyOZsdwe/oDoG4D0Xn18hs3dGWP7rGxMXHk2DEE1zzb3vXhgxRykVlVPppw
	 mBaBugvgGM6qPzB1nY9uhmQZb9m5mMeE0PwVYLd3cc5WiNSM/9vrteuHx5wxnt+aU2I4M
	 v5BHhX1xuygB0L+X7OCWGy2NlsR1yW+aQQ3eJxHqzCyKEDT74i1nBtmeGW9KXQJYMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4lvNpiF;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BD9606A32F;
	Wed,  9 Dec 2026 01:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BD9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4lvNpiF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=ZJbvaKwz4TesIQ87WXjO9zFXRsr6tKidGKKvFjqwRDg=; b=u4lvNpiFH4WiI8KH/THGfFYIKe
	EEkKxLcXIepO8fUzNWkRL8eim1SyMLQSFUANruzT4h2xUbyV+oTlvnJ8edBRUnVuOvazYZAIQbigj
	kxYPEWldg8O3kQdsUuIM+ngzyD8UxKAkiuVjK/2Cy53LZltWuJya45B1V3gSly/UJHtktKzxKgE+0
	ql9wBcNXkoBqG5FNyi23Ls5qsbE4NBmyaFyl7a1kAMf7SnIayVpmFZTWiLT7DlSEBmouR+URbQjzb
	ANq+HD/yXHZa/Dad1c48IFDBSvrXFV8d70UsKiCqDlpIh8fvdAAnHPh7AKwzbD3gDJ8w3LIn4ohIV
	+N7VJIlQ==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6D3-0000000Af0f-3YhF;
	Wed, 09 Dec 2026 01:11:06 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: linux-kernel@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Doug Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH 1/4] block: mtip32xx: add blkpg.h header
Date: Tue,  8 Dec 2026 17:11:01 -0800
Message-ID: <20261209011104.2861034-2-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209011104.2861034-1-rdunlap@infradead.org>
References: <20261209011104.2861034-1-rdunlap@infradead.org>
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

In preparation for moving block IO controls from fs.h to blkpg.h,
add the blkpg.h header file to prevent build errors.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
Cc: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org

 drivers/block/mtip32xx/mtip32xx.c |    1 +
 1 file changed, 1 insertion(+)

--- linux-next-20261207.orig/drivers/block/mtip32xx/mtip32xx.c
+++ linux-next-20261207/drivers/block/mtip32xx/mtip32xx.c
@@ -21,6 +21,7 @@
 #include <linux/module.h>
 #include <linux/blkdev.h>
 #include <linux/blk-mq.h>
+#include <linux/blkpg.h>
 #include <linux/bio.h>
 #include <linux/dma-mapping.h>
 #include <linux/idr.h>
