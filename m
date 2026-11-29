Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980334;
	b=Sb8Qp09E33rHgBOWDQD2HFkwMzULMA6kDEp8neIrJHXmDNakK9CmEE21t7KgqRIRJNSY
	 1UXEDKHEruPBaMx0npmxBBXSAka6VhmSCkZ+kALxX1M6VNpJVLYt+KlIek/S3AD6f+xfv
	 +E19DR7wDuo1Ou4tWNiw8FZc0/im1m07xSu+4oMa0qlIpOTO9qKmPiKLJBtt1JMG47TEr
	 ekgv6U2lTNiC10X+5K83zmthbvSxEaEWkyfYWMKtxqTHPH2+I4/JxQ2zQF9zy4UyM6pg7
	 /afUgi3H8AbWUQ3II/VtKjVULNG3CaFU8WRiLA7j3RxpLvvF+V+vJJtfvnbSU+JxrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vkyCoyc+v5RATviYfEa2L2YhYWK0RUSzBZGEvVymqVo=;
	b=oYdOCMgtuz/cIb/prFkcHcX68X5IgZ1uuvT50vIbGYAPEzBpuRn03WaU0Rc4BjdhbR2J
	 sfDB9/nZaPLyg479D89rJKMBsVUXCKngIlp6Z18N8GLCyZb22pLQY/vP4Eq6iNDI3ir/e
	 AdfERZgLDIYA0uJK5JAVUKg5law03cK6S5IAIk2jys83PLaSmrf/H+kxHiGa6TVIjrkdM
	 ARqH94PjXC5CMKcDZNLzs7WKbbEaV8A71UeGw0CqHLvsIWr6NQGXDgYhSgroFsM/PbF1S
	 g1Ndmjn9IIQ3bgbhRvIPL6IMDBaQn1ftWVJ0qB9UY9RyITofxDT0IcKr8U5yUfu4U2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vW8F2lkm;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B06C606A68B
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 19:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B06C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vW8F2lkm
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db8985419so11884906d50.1
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 11:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980333; x=1796585133; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vkyCoyc+v5RATviYfEa2L2YhYWK0RUSzBZGEvVymqVo=;
        b=vW8F2lkmYqgWyEksz6Ze3gX259YhLxJLeYX+L1KZWdwNx0oYC+M2oEG5/BaYYsZAXQ
         a+V3rQBXOESUnTfdDKr803LcmWg826uENl1zAteUlKQL+qFcThQPHm25asLeaQ46pLJs
         zQYRwvuxgd+U52c9kUTVb5SLQVFR26u+ebbV0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980333; x=1796585133;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkyCoyc+v5RATviYfEa2L2YhYWK0RUSzBZGEvVymqVo=;
        b=Zs8NQFxeHtoCl9hqXpcla5a5CcriMGDbShNKISD3MXl15np8iqkUBCwQz8YP0WI7Fs
         K0vHkyTAYJVS2Q4fVbXEjkuz4sX2kwwnEwi76/qgNjWnO9+0kTWvz0kIHXDBJvMnLNLr
         rmkfoeiwi0eQ7cJ6HCIufgZrwabZB79irMxDVjx3HaBsTQlDy+JELJZNAS99LHkgGar4
         MYxNyuBJXr6DNGQzIqFIVfj2/uWeZcMFioQd3eZoaoxNa9HXmxhXh5LCq/Lr/bTA2tQC
         y5dovuL26kJfIcLvrCBVFToAe0jpylUi5X3LG3ZpgBGnT3NYQ4l3ZfjVlw8e/IziFIBS
         XWCA==
X-Forwarded-Encrypted: i=1; AL+hErGa6jM0LtgM/B8rtA5ikzLgW6za4irQPfQIxWZD47P9h1fd62JekmxrhCnkGSkOp4USHYkqIZSY45h1@vger.kernel.org
X-Gm-Message-State: APuU4Z9w83GFRTtcCp42J7t+ezhX3HctbbR8Ui9Scmive01FXL6Hbz89
	1PYGUPErplKt3xNTU8/UQKbWZWxgi9a4WDU0n2IOX9qRAatRFdvxnAegVpmR/o5qLa4=
X-Gm-Gg: AZFdTZcq29YYAGbEjvjqu0yp/8rV20LZQV9i1eJk7zxPjJYsEauq7MuS51YPKfpLoRP
	JX+/OwbGrZ+MjosCZI3jNG7OCEUztdqdhqeTZH9xF68y7wLnsAc7VSEZIS1/giejJtTpbeLLqJ2
	ZTS77XorzXNs4SlnEq2pVvfRoWtRWrBA83Xs0T6zcXDKDho7Q1B9uIasJMXn4zCVzaIypSLRjQp
	ib8LZqVeKcoS+k2Fh00zzBUkghHMPToRi027o0I3QrRkHeNXm0drR13NmDoGqrhEG6etHX0OFxb
	Er0BZPvcEKxxJXMCvvXdp5QbTIQxhDjgl3cAWVu2xl3esNNCqke7zRXJ+2Y5Y0Dk78CW/HhWneP
	qGn7hyc1rCLKLc7HqI+QGZXrbTkrrXy2BcES1eWNTNN6IdvGxlFw1RB+QDfZAfV0fR8kcSHwQ0k
	ti7/yeA+3VQ/DY53cfa6ly1NNVmZZIs0sp6FrKPRr+KWDoolWqaco2aYJ+/NPEOZg5QH4TA8YWF
	swF0Z4I/i3XVWF6TbSSPpiGDQ0tXOW59CYvrGrPal8S0GfMLh5NljaKO4B+l0/oUwGmv0qEFAhn
	hABJb9C1AjVJ2hQGo/xHT74dyF5JTI1+AgEKdfeNAun6K1ZxXinpvbrjlchGS+9npNL1NG+6nMT
	xjBmSNqBXZIn5swaJoktI3qBiCCGcEaaBW68TIlYtGzHrjydEdmUmxF0z89h6WT+a7e9Q2GHfDF
	YpswuuElhBQ152F+cnqjEeKXye2M4Gbefz2LRw+2TLnr5ieP5EiqykzFu8Y16oN0yI6hChPiaee
	oQsxDkkmzue5qZqDv5PJa5A
X-Received: by 2002:a05:690e:5d1:b0:67d:bdcc:4236 with SMTP id 956f58d0204a3-67df449a6a6mr9328480d50.75.1795980333221;
        Sun, 29 Nov 2026 11:25:33 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm3863130d50.3.2026.11.29.11.25.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:31 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:30 -0800
Message-ID: <5c2386eb39d873c2a5e875d7221f7f32b0809300.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 5/5] scsi: sd: Fix truncation of WRITE SAME(10) requests
 that don't fit
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The modes and the limits keep most requests that don't fit in WRITE
SAME(10) away from sd_setup_write_same10_cmnd(), but they can't stop
all of them. One that gets there is sent with its LBA or count
truncated.

For example, bio_check_eod() only checks a bio against its partition,
and it does that before the bio enters the queue. If a disk shrinks to
2^32 blocks or fewer while a partition on it still ends above that, a
discard to the end of the partition is sent as WRITE SAME(10) with its
LBA truncated. So is one that was checked before the shrink and entered
the queue after it.

The block layer also doesn't split a discard when max_discard_sectors
is zero or below the discard granularity. With scsi_debug, 512-byte
blocks and an unmap granularity of 0x10000 blocks, a 64 MiB discard in
writesame_10 mode goes out as a single WRITE SAME(10) with a count of
zero. scsi_debug doesn't unmap anything in that case, but in SBC a
count of zero is intended to imply that every block from the LBA to the
end of the disk should be unmapped unless the device sets WSNZ. Writing
0 to discard_max_bytes while a large discard is running sends the rest
of the bio unsplit as well.

sd_setup_read_write_cmnd() already fails reads and writes beyond the
end of the disk. Let's fail a request that doesn't fit in WRITE
SAME(10) too. The block layer still has to learn to split or refuse the
discards above, but that is a separate fix.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index f4db971d7abe..ab264a829930 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -1188,6 +1188,9 @@ static blk_status_t sd_setup_write_same10_cmnd(struct scsi_cmnd *cmd,
 	u32 data_len = sdp->sector_size;
 	blk_status_t ret;
 
+	if (lba > U32_MAX || nr_blocks > U16_MAX)
+		return BLK_STS_TARGET;
+
 	if (!sd_set_special_bvec(cmd, data_len))
 		return BLK_STS_RESOURCE;
 
-- 
2.56.1

