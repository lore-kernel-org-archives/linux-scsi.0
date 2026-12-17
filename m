Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551465;
	b=qQAju0uyA55mKGDUVlPTIjQiEut4jPWS8aInfarERL0U7bCibF47sEhLkSmfFgLm3wlM
	 RuRbN4urSriefJPQ0X94YRWcBpimqoUUmYptdGqhDVa78RHekBe97P7x+PzcmoVF0ksoU
	 aurMf9ERDAjQYf8ovkUL/fVX9wT/fdUTH0h20gA3To283U7vzRta7a2twamaN/pxUJW4l
	 z6IytwTsIpyJH8zLneXfrstz4h98wDNCjUfsSh078VMpAWQIUa8mBawNXWGN680ErWwQQ
	 onDXBzrXcwjJE0ZN+bcpWHf/nLXzW1Cj95e3rv+oQp1vRBmw4OAw4zioZTjoQA50KtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551465;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b38UN60uOvnJdiv9kmiwf9VkbY9TTHBzXBSyVLvMy0E=;
	b=TpmmzONBw0CnRRfc9NeJ8X+KZ1EfCQ/CJPXXkRrlCbAsK9FUsKiXC5jNTDHGIZlr7HXB
	 slirza7RMSuD++KbGlkqe3tl7W95Vr4eEPo6Edzb8uGyfy1TuyqluJa4fWcavjDFB26vc
	 Q2PngVSYFcsdQBFoMAIoX4V/F7OtmuedbeJW1rbo5aP6y7pcyVLRFz3nWzq11lMsymd+L
	 w6SmQ4AFYbDsJddYyvbADYShWXk7bh8WiOrBQvnB/pGTav0HC++WIFnN7qDK30igf2kZI
	 195/wuIFgdgrgSolFzFna+chPdNvAMz1cxfTNvW1O8JPMNVNLIncoWoXFIjPKVEqWAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MA3YOgGN;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C33A606A329;
	Thu, 17 Dec 2026 23:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C33A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MA3YOgGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=b38UN60uOvnJdiv9kmiwf9VkbY9TTHBzXBSyVLvMy0E=; b=MA3YOgGNOFQu+IoHLS6d/r3JX9
	BoG/x6lT0uL49a3iDog8hSEKn1h8Uw9caxHxRwpwO2ZdfCPzrUx/ssuwGrIi8eJA+zIxIJeZkaPL+
	LM7p2HlH+g3g7/yfSTamKwrLIRbF7Afh4CZnWI43HCcqPzYhe7oFc1TgJYUPeFr2ZSWtqpsQPm3Di
	p3dH3lwdCCKvdZ1xGALKSPhcAELcOMKqsSsFTU8YaZLr3jAeel5etpzQeQlbORDPsnHb1pgv3cswW
	8o/eW/o4f0ULiFlxxU0UwHQb5W2pHeqU6lJQoQFW2vSPYUcOnSLlLsLX8R9fWi42Bf6pCG2Pi0K8j
	6b0HsfwA==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLFV-00000000mSO-31tY;
	Thu, 17 Dec 2026 23:51:01 +0000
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
Subject: [PATCH v2 0/4] block: move block IO controls from fs.h to blkpg.h
Date: Thu, 17 Dec 2026 15:50:56 -0800
Message-ID: <20261217235100.1583480-1-rdunlap@infradead.org>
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

v2: address sashiko feedback in patch 4/4

 [PATCH v2 1/4] block: mtip32xx: add blkpg.h header
 [PATCH v2 2/4] blktrace: add blkpg.h header
 [PATCH v2 3/4] scsi: sg: add blkpg.h header
 [PATCH v2 4/4] block: move block IO controls from fs.h to blkpg.h

 Documentation/userspace-api/ioctl/ioctl-number.rst |    3 
 drivers/block/mtip32xx/mtip32xx.c                  |    1 
 drivers/scsi/sg.c                                  |    1 
 include/uapi/linux/blkpg.h                         |   43 +++++++++
 include/uapi/linux/fs.h                            |   49 -----------
 kernel/trace/blktrace.c                            |    1 
 6 files changed, 48 insertions(+), 50 deletions(-)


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
