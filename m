Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551465;
	b=j12Nx18G8HRMDpFQLMpZ1EUUk8Dqi4JmjzJMGHz1k2VIg1X/mwLepDksaJSzEklIPbWt
	 y+hrtd8KsIx0dRI/ABC0Ppz8EcZU3hJOnhwgOwhiSO9aN+sELmx717MRshIIgTWS4jzng
	 cLfjrLiTa+/jFcb+td1pXBMufE17lq3ZPf6i9I/aKz732FWkGYAnrLTeAdl7AoJAOpZXK
	 CO+TymvE4RA1Z0EQ0A5HwyIkpOpBoPxjWCPNKchf5x1/8WkgkZ3Vrw/RFAP/Rs3qlHXm3
	 6msJ3uOG8L7WNPXo+3E1Cs6mOE2gVK0PdvzQ9kYoJGmmEYpm4NmU319jJo9T4LFY16w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551465;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MeheAVlvRntDeMYcujnkk8l3PU70su6hF8sl4fsB2Tg=;
	b=K9IqDE42VxFJTYgHyuRPdHyP68UMoLmsUXSj2D4jvRZP/ZUTvqsBgN8JJj64freekRrX
	 IbJ1b2bw9oXq5ZYXbKbiWW63Niik/i9yOhhe8OmjjZlEnanMHog63fKk/48kT//nDQXpP
	 mjkhbgahxvBq/0Glg7dS1veQ6FH4w7Te4eSKPAalp5SMEPX0LkBV5Lf1TBJ4+AkwQWSR9
	 w27Ym8+G02Y3EfieNbfJ1xB6z2Q3LUCxNa6Oap1W4ywStcMQnm0DDPOms4JnUY51iyMGL
	 YgT3Skzz7A+a9zMzFMQsQF+xXqRC7nQ3qQ7P9XUjQM6liKz86TOjl1cL08JrcoMOK3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=key+oXoc;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2F0606A31D;
	Thu, 17 Dec 2026 23:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=key+oXoc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=MeheAVlvRntDeMYcujnkk8l3PU70su6hF8sl4fsB2Tg=; b=key+oXocqt+F48h1QdXbx5Ui6g
	32pdpIijHfStkB5tkkwX95ZFDXVO4MGbHjglZ+Zx8jq1aLJb3s+xLOi14p/MYcvdyG20SmbJkVbfY
	NinSAZNsW8DOTolaTxlF/BbfGm2skMhINrvBCt3fsOmx8VcovelWPhK08DSVHa5hfljYxiicE4IB4
	p7sYPl+hA7P1mVoi463blX2JCizR/h731h+onWSSpPZdq+yE1X9N0Ao1N1Pj/r3QIDO+Y2NXu+xeY
	wlYdmY5eVx60F6uDRTkyU6Yno08o0BdOQtTTYAPJwck3Zmrn8xAIqKP1wUXXf/spOujTgOVbx+YeT
	Lsb2aDIQ==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLFW-00000000mSO-0soZ;
	Thu, 17 Dec 2026 23:51:02 +0000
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
Subject: [PATCH v2 1/4] block: mtip32xx: add blkpg.h header
Date: Thu, 17 Dec 2026 15:50:57 -0800
Message-ID: <20261217235100.1583480-2-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217235100.1583480-1-rdunlap@infradead.org>
References: <20261217235100.1583480-1-rdunlap@infradead.org>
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
v2: no change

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
