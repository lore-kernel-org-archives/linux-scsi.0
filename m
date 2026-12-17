Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551465;
	b=ueQBfJUNUr+XqFTFTft0vOWNhJdpPDdqmeh7QLgKljPdZFpK5QEi6LeBZKFOzr4+RDC4
	 m7GjFmEACJ6Z3vZbKQAgiMXUXxEgBVKIutigCXBebt0/OhCrupDzBMz7j2ETywRYi8rFs
	 I8HUy5mYoJEVx7WOLyFlwbcvRXVQ6rbVaceGKDp3OLKwRm76VVSCWxHfw0lOtZiOzn955
	 BcU0YqkNYuJO5kf82yu87vgW/zbDlYUoyYAimZY06jJW0RVyR6i8bLYhh91cozW1wtfBZ
	 UkwaYz47bHI2C0mmKkdd2OHWPSOXmShOGmK8v+gAMLUYNfUU4zC/HhfnkC0cwOQdd/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551465;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=izmMdYR5QqDfdQN6k4iJsRw8BiLTrbNozeC71MEvyFo=;
	b=BJwFS7NCXp4lgfHpLi0yATnoo9qAwyxeJ8pPNguIaA0iX9cTqblG8IGy2x5hI2quk/rG
	 PHFb2EXzvPCYqJRWLWVQP619vRQxdgSlHnxLLNyoPNNtLLdjpU59FXCTCBtm1xz1TbQv1
	 l2rLamvWhW8EVUrEvGjV5O+rA3VrC+SAzchWH9gBMnCe2qLQf14w4zZ1M7W4cQHSiDu74
	 G0rEqVLVcXRw4Bc5vyBUzVqWdntMsOch0IVPkOkbd5xo1QBWJ/19OoKxymx3lsu7q+1Oq
	 qNqL/tadOFNBxD5a3tV0JKAPPxfJzKAgB7s2iBQfTMzx8osSqSGavxfcOmwOeWbT2cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hDpjvQ7w;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C312606A323;
	Thu, 17 Dec 2026 23:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C312606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hDpjvQ7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=izmMdYR5QqDfdQN6k4iJsRw8BiLTrbNozeC71MEvyFo=; b=hDpjvQ7wc89601ypTTcpNeZsEF
	4y3b76cbkji31/0SgCineacvP4ZeVHkLg4OoMagkBn7E2XxzChJvvRn4HN1WHpR2LOsNsUFpcN0yg
	Q4eC/1rdLSPOnHWqiQZBrWVUV14yyYQSlMJ7sA2K7HbTTYRKJ8CpUXTULmCnw1Xzu7Rn0TYc/1e4c
	i18Ev2DIw3Lo6Hnm6OtBnNchO0dmbSTaVsbzciZuCBuHrfMOvdAusbDuontTXKAPa3/5YEL2XGk1L
	1Eahh322+XAITHSDciXGbTWjzJofIr7CWxYWzgkz4wuRXsLCmJufnukbbtnCbqNYBHv3GRCMUtFV4
	H8sCCKOw==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLFX-00000000mSO-2rU6;
	Thu, 17 Dec 2026 23:51:03 +0000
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
Subject: [PATCH v2 3/4] scsi: sg: add blkpg.h header
Date: Thu, 17 Dec 2026 15:50:59 -0800
Message-ID: <20261217235100.1583480-4-rdunlap@infradead.org>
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
