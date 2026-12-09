Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778669;
	b=4sMBZOJCbLMNHTE0uqBFZRBcrAe3OVeQNzstZS1o5glOgqqlKr/Xe1yfNRR1petpDR+V
	 FAcR2ZlJ8qFvlxHqU2mkZztgdd5jDIDs7fy5zjTLP3Tlnx8PIFabSq1o/gUDsUBL10MJb
	 gH3g2scPATGX2iXNtQ/lsybgvnr87D2daf2hmWwoZzzYKNQFSOhnFvzdOrlA2fYTQwBwu
	 ijgoCVyb3m1ErAkf3Nb1K/AaFhAlpxpsT2M6Oao3FYb3FziN45uvjurk9W6KDPJTKyQtU
	 jwEU4EejM9x1Go2Bx4Ws4iu4BMrz1oWx1IIuUphZx59B73eyLQNOwZTUjoTmFsNHO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778669;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=37HIdyUbq/EckguXt+j4h4UvhY0SojySfZD55eTEMxI=;
	b=hDFI/ZS4046HfzdvO25O4GiP7rJUQWmaZGh6P30x09GfwR1pZNoGjK22V6Rf4czie7Nh
	 nqgb3Fm5G46NiTlKgnPzBVvoaJhrP4DQBKDSk/ewKqbXBUU9AKwyER138nZrKyuL30hlD
	 Hx+Byil46HNuv81w50OeQ4y1yxEqap3RwyKfnpWzDS3gFWYc9Cs3C4wfVfA1cd3TEYAiU
	 Yw+wxaee5R8Kbc7fOkLCCumkwzth7VeWy0EYOGS+Kjl1q+5sP6s5D4iZFm3MBi15oz6n0
	 Tp+FvY0QSUpZxYpTe5yD/Tvz0J9CUxwVqEAC0MzPKBM+y9UTPX9614oJ6Zg2aL6ld1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WAefJSli;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36987606A32D;
	Wed,  9 Dec 2026 01:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36987606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WAefJSli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=37HIdyUbq/EckguXt+j4h4UvhY0SojySfZD55eTEMxI=; b=WAefJSlioOwGf+QL1GMT5DX5LM
	dSGWxJ7dy9tPMWWLDawB31KQ7IEX9m/M67O4jmJKv7/BBhbiNROQhK3g9gtq7rLBORLKOfot2hTb7
	aIrmL3LAgjfXZOkj4MYroRO5+213mzukXbtRK3Tiauo3+ybKMpYl3xgjspziNhPGlUDIpSqSDLeBx
	Jhf45h8e1s4W/fncGJCmdgu55uE/U0sQcZwWYTaF7lQzKaDAUdN+lOQ4up4EOnXNFA0vc9o5Kaptg
	8RbkLjqaMPwvx2VTg/fC6r5f1QacAMHd6+4bJ+NNaKw23AOqd3exA74rruazAGfP/Eaq3UGPmAf0S
	4JJArQZw==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6D4-0000000Af0f-41a4;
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
Subject: [PATCH 2/4] blktrace: add blkpg.h header
Date: Tue,  8 Dec 2026 17:11:02 -0800
Message-ID: <20261209011104.2861034-3-rdunlap@infradead.org>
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
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-trace-kernel@vger.kernel.org

 kernel/trace/blktrace.c |    1 +
 1 file changed, 1 insertion(+)

--- linux-next-20261207.orig/kernel/trace/blktrace.c
+++ linux-next-20261207/kernel/trace/blktrace.c
@@ -8,6 +8,7 @@
 
 #include <linux/kernel.h>
 #include <linux/blkdev.h>
+#include <linux/blkpg.h>
 #include <linux/blktrace_api.h>
 #include <linux/percpu.h>
 #include <linux/init.h>
