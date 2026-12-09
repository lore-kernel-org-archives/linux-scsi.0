Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778669;
	b=p29NrIq1mRdLuaoiQ/kCUyv3eqashMwklFbEMc8Z46FUoxnv1Mk2h3tgUwCsJNAkg6DZ
	 Mn9EHOLCtc4jchVYqJ8CvhJLHSWXNZqyJN88yYQwj6k/uX6FGzNGXDS4f4PMrCw5GGYm/
	 Nm9ItflpNSCEPT4XZYpE88lFmvA9tVIrlrKgoK78rYNmXgP2e/z2TC5hfPFUNJ6plv+d+
	 Z5HYKiwTliAGIVqMvAEnAVQTUlFTtBJ3Xx815X+yDE6df6q51T+qpABS5Gle7MwoteJgM
	 8PEKwwMRHWSMj5RPZqvhKD1k4k2AlDkT204X166ZSj6otfC2ggmYgVOQMJWfGE6uqZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778669;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zJt2+r1fqbDqPMk4/oTY0pQOl77W7Kr28zb3QddSMlc=;
	b=NWzy68oKhVlp6PqlHgmDRVf7lFiqEsWe7fFb+cWbZIbn6DFao0dEXotIWyQmlwH7PoVy
	 Qi6ld+elKS5AvZ7rdTjWCXpRoG4EjlZpC4dboyJGNrlzVB5kkg8llSTlpGOTgCrIsJIgr
	 LKg7+Rb0LW/Hsj+RrF+uDN5dzRJANXfJtjE4eB3EWZr2Mq4vYTUCSwkMPkAkSAn/DpNOc
	 wCddkGZnf6ESzqJL6xW3ikiSlSA5mG8/wr6L7fQDmirI+yFCqEst+nUJMn1YY6SNHnQwO
	 doxZPVdRxbiVJjeVZvuGCZfHJHzyDIL1+XWRmRtOj5Ee9NCGz32pbs9H3WrE0PGFJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hAQ10n9g;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367F8606A31D;
	Wed,  9 Dec 2026 01:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hAQ10n9g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=zJt2+r1fqbDqPMk4/oTY0pQOl77W7Kr28zb3QddSMlc=; b=hAQ10n9gJc1DlDVVLlcC7By0a4
	GEtobVtD2V90bmSRT1Swkcl/T3c/V3fvxd2pQpMO6NT0wnh63MLZ3HDe+lliIcLzizs6Tq45r6OLy
	I4H+QQMMoQ8tvodIGHhFgvbWuAs2CHruqNaOhOiqZ6zhMaklzbfpmnV7/y7793KHrMkyYI95ZUdeW
	V7Mr6drNqxdirnn10sbkPCbKlSXf8l3YXOuqlr/pBPMld9Y3+KxYOCuEgphx2p9gP0PSQPXbJmNaF
	KvvVhx+QQ7A9sOd+NJuU3aU/ToYnNHr8pUfOp8tVfhasSAGGs+xR4Bpp/Vjn992VUwSrg6h9PbusY
	/X3XEjHQ==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6D2-0000000Af0f-3sLu;
	Wed, 09 Dec 2026 01:11:05 +0000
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
Subject: [PATCH 0/4] block: move block IO controls from fs.h to blkpg.h
Date: Tue,  8 Dec 2026 17:11:00 -0800
Message-ID: <20261209011104.2861034-1-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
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

David Howells write in 2012 in fs.h:
  probably all these _IO(0x12,*) ioctls should be moved to blkpg.h.

Do that and add the blkpg.h header to the (3) files that need it.
Update ioctl-number.rst to match the new location.

 [PATCH 1/4] block: mtip32xx: add blkpg.h header
 [PATCH 2/4] blktrace: add blkpg.h header
 [PATCH 3/4] scsi: sg: add blkpg.h header
 [PATCH 4/4] block: move block IO controls from fs.h to blkpg.h

 Documentation/userspace-api/ioctl/ioctl-number.rst |    3 
 drivers/block/mtip32xx/mtip32xx.c                  |    1 
 drivers/scsi/sg.c                                  |    1 
 include/uapi/linux/blkpg.h                         |   42 +++++++++
 include/uapi/linux/fs.h                            |   48 -----------
 kernel/trace/blktrace.c                            |    1 
 6 files changed, 46 insertions(+), 50 deletions(-)


Cc: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
Cc: Doug Gilbert <dgilbert@interlog.com>
Cc: linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-trace-kernel@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>
