Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778668;
	b=HzbuaajzkQcEi+Z5wbOG591ygb2Vzze0CoUpRupKbyb9Aq/o+0uxgZV32Xu39Aq52/eC
	 j/pARBs2gHVnzUqYXQvafM8j2uNQLVE88eA2ClUpD24y68x5Uj3uNXf4m7+wAYoMkWK6M
	 yTfxasfL3QIOwX7nQrgPj+U29fNaZxzA48UX9u972Lsr8dawKBPN8WaVkPWEj0gbXMfln
	 fMJiAHTSRtANuxTo/YpW0NnhAPIEArjUkilHRySvlZz7+nFbiIirQPm/2nunQcNhX7VaQ
	 +VAy0nD6XRbtaQK/nvCWZ6YJ2wTaR7+XA9O2rkt9ONY525cTrN85zZ6eo7qDwdoJbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778668;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KtXsILS36vxtTqaMEAJh6WOUpOEvvAfFsOSuKXZgCDI=;
	b=Bc0p5pM8sek7j+t+f0WSixbmTGpZy+QJ4cvGVRAZBSX9OELiHgvKvxnb2xQjVVH/CdoM
	 l6Goxnek4cGSzHzD5RTbCfc0+nuPBKQOa6Ds5tvWMWHhZXaWFkG2DGiRFaIDoglsW+Yo1
	 g8CRDVah743Hy06Aq2OCKDj9zKAOdGRSBDLxVxI0SmPiNOVOLgY0fK7D9uCqYy19yQy4E
	 YKlmGm4IRwg4uZjB1M7II29uJOju1cT0MNyReJcnBUcIcTaabS8O4tmi5llPr7OrCIz8M
	 IR/6uCKCPCSB3gucGBpbfwBFYE4HkIZlSs7u3Ol+UIZpcaBZ2um7ZSaXH0U6UV1HZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="lVr/aReo";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368CC606A320;
	Wed,  9 Dec 2026 01:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lVr/aReo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=KtXsILS36vxtTqaMEAJh6WOUpOEvvAfFsOSuKXZgCDI=; b=lVr/aReoiOdAAyteeXlUeqyTNd
	WxA8Hxfp/pjR72T3evW93PoOipTzVg0CNFooPB9PgshTWON2YOesp/cAT3PeTTf9bLQQ1C8tYxGun
	n/kPxB5jMUQAZNHhZyozlrSgJNKhIEu2yCR4KgaD3KbPY3dXVY9rk5/3HwzInHsKM0snfQv0emcL0
	gYvsOk/C93YQ0onKvkCLGKOMgB4xMUVLhHeTYDS9KeVjGNG7hm/lgiFiCcRkhJoc9FnqX4km3Kv93
	12E+BtH8M7qiPhdkUuxqc4VtZ6O2W7nh2YQAAMM8NYW5/I1w+FrHtanUjnJW2bKrTiG0vVqK6LeXL
	xm1XX6SQ==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6D5-0000000Af0f-1mnD;
	Wed, 09 Dec 2026 01:11:07 +0000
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
Subject: [PATCH 3/4] scsi: sg: add blkpg.h header
Date: Tue,  8 Dec 2026 17:11:03 -0800
Message-ID: <20261209011104.2861034-4-rdunlap@infradead.org>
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
Cc: Doug Gilbert <dgilbert@interlog.com>
Cc: linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>

 drivers/scsi/sg.c |    1 +
 1 file changed, 1 insertion(+)

--- linux-next-20261207.orig/drivers/scsi/sg.c
+++ linux-next-20261207/drivers/scsi/sg.c
@@ -41,6 +41,7 @@ static int sg_version_num = 30536;	/* 2
 #include <linux/idr.h>
 #include <linux/seq_file.h>
 #include <linux/blkdev.h>
+#include <linux/blkpg.h>
 #include <linux/delay.h>
 #include <linux/blktrace_api.h>
 #include <linux/mutex.h>
