Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551464;
	b=wrwhZFMJv9FUgIbMW2oMg5oiCxw80GS22KfP0evGS40MgSBJGCe1qiSmNtx2uxXp3Lqq
	 PnNM8YFQiiOuzEP0lYO+w05FtsXxT8K3ga0EXJK2Z/VGDsMJaD3U+/Y1sBf71MTxRPDIJ
	 eVcK4Lg9AbeJRhDT1yfbV2XG/oO+T6rWgJCSV94jOSzt8CzhzqGHAuEv5WenYiwSg9Uq9
	 WKXMPssUwpF9ETAvz7B8rS6ezh7CoH9/VG2DbvYmbouG+G3WITLf6KAj+cgG55otn29+m
	 +Xt8Gzr8gYKMj29QvjPDM1oZixnTKThCpXbNYBPXYiX3u/pePNUoxdwe45YhMzrABMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551464;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V1C9FskvfHgdlfuSExIjWn54MeZ8c9M1LehRzXdeevo=;
	b=N6ZHEofa6zkgQjJD1h/48q1EmHUeLgN/xa/DWn5xwGj6vkQ7eKY5cCiPirbciNjlbyHN
	 hPVyqo7vVVy3tv23qdWqiMDU/mc1AqNs3NwiJN6VwL478klwkYQzPiG/OlfPaGl9ptaUa
	 9Ag/FJeritQmqPOslXLEtB7bG6kMsx0sTAaeAe6YPKJzpOJP2TdKRPTp6Xi0S+MZ98xbk
	 4JMQo9/GIMXkSWN7r1whKGjjR3snALNwaqoKMZek7PVVu/WEE4QqSY7HToiH5JFSXqqOA
	 iv+p4BM1aodYQpZBeil34vO/s4fuvTABZ1PQeC+J1+4xwZGXJ0ILyJM16/EDv9ippdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rFFSum6U;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C367606A32C;
	Thu, 17 Dec 2026 23:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C367606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rFFSum6U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=V1C9FskvfHgdlfuSExIjWn54MeZ8c9M1LehRzXdeevo=; b=rFFSum6UOloVmMypl/g5nbWSWr
	9VS2IAFnkJHn2IrcqP4A/bNkWNwq83NQvRrnJMny0Vk5/lRRfSLZgeQBvtOQmO7RJHoJ2Wj1f2zol
	BaxANJWOyFxZwuxIAPndA13Fo0GeB20QQpTLV6dpvHtfd2vgZsU4FM/m5Yo8W9EH+Tb6xcSGWM91o
	5fthk4BKEsjWA0z8OtG1R/N736jN5ebbp3apoXNZdTdDLANMQ/FKumPp4NUG6NILzVW00peWHVdo2
	Hh/aV8USldcx9pUWO0SK2kCRAWUX1JxZQd1UW08ZS5SqqC6VGjFHgHUii7XVouA6a/Bri2Jz8SGIJ
	i/1c6kxA==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLFW-00000000mSO-2uLa;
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
Subject: [PATCH v2 2/4] blktrace: add blkpg.h header
Date: Thu, 17 Dec 2026 15:50:58 -0800
Message-ID: <20261217235100.1583480-3-rdunlap@infradead.org>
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
