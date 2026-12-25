Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227190;
	b=V+Lq1JltMEzY30FCQbkC8lMevOrBQZjH1Uw4NM7KlISi0jmrGrAJRebABtn7ZVaSz3QZ
	 cSuwnIssX/r1QItYUGtZFHgK/fj+zIy+0DvB27sR0RXbcqUE7skHkKikMc1oKo/UKcFtX
	 H3YX/Ngq4S/JXcY0rDhK6XcklUHwNhWYfv9VsbEzTaA8fF6YmXI9ZEvVUVkc8N2pG0DXF
	 V2Pid3QnqXItuouX3nE89W2TS+MeshmdkZkdfu+Pn1jTGSjPg/z/cU+edYs7BavHT3ssj
	 /yeD8aoVhX4YtWhUgEo++9TxkVWG+DvLgJgWq5LL/iLzUxt54164ypp1FzAXz6emTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
	b=RgtVqc+mUFQgieEqau1iZ46ROSLLtFBFTPbOwAduwLCsUtTavXcGFj1f5I+oTcRFisUg
	 nRVJNDABjGLjob/hkC7dERBssTzpkPCAS6DeP5NVOcosZUovR3bDn7HwN8qi+BXg1xtQY
	 oS10jsQRsAiTUl149dqNdm5HGZndr0N4XHGOkMEXR8KSkED1TKI2ZtJIiT59IKg+m4lsh
	 15eUm/VDrxs0XWRngwf8CKMutEFJSNczpP42K2pLeNuSKLky0Qhlcm6wtqpxM60H6P+Ej
	 UKDwEImN3qV5AH9sVDBNfOn9GqfbHYbn3IynC4HhIL1Q8au62np7PFyx2xlrxLGhsSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5SNZDgw;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E316F606A31F
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 19:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E316F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5SNZDgw
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso6715182eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 11:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227189; x=1798831989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
        b=d5SNZDgwXFCcrnQYYFwMDgIJhcXsANMOE6HvTDV8YDWj/bme+uZihF1izbADm6WMux
         beia+yFYKU2+qqlcXA3fQFpAzu6SOrk3ZYE4wLMniEt16sHQkpGaGSwXuY0d0gPApN5L
         dJLBPWiBqR6nbEfRrcDog0WbnycGev26vwVo5tl3dcy631xD0YP5PffKSf+tFJWkQYNK
         87W0LCXlF0VMfpEzMNVFG4zGnQlG0faYTKfrWapU7tsr+UNXGJaHBBIthpaFiXdQP/5J
         ngbPwgJ6Xn2zwxoKvmYKZ+5gqgpZL3+ly1zPpRJPOjMIoxYISw3fSKCZZ+HkSuhjKAvO
         7zfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227189; x=1798831989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGYuzuTSNzNCSJWTdYkYZo2YOSmP/fiJ1ZqH8nFne14=;
        b=POQ1AvqdJ+IBaEVJJTD9f00ld0Uey/TSKaklqgp2Qis2oo5VhI54n2M88xRDMxEhEZ
         UleV6qFkJMDNb6RQiH6DKTjeQ6A5ksBSKpPu5fDZsPNzoiOJ++Qm/WmXeyzTgQr5eQqT
         MvM70rbRfyf3CLLEs+neu1AbdkD39BI+W2DN9pqOfAkAVr2X4zns7fzO1QS8uSEH+suq
         23IWNsvyNxP7eV13vZpMD7xZDnRUsRK2XiX7WuyPHn0o5ULPeEthebbm1XPL8CnrMuDJ
         Ceoo7H2XL7b/x5q61o2mTrQNZmOlUvezrUKzqmoc+NY5DW6fX1aWftpcX4rnXcbyEEFP
         kU1Q==
X-Forwarded-Encrypted: i=1; AL+hErFLY/k8LjWW4kuBUHjNtcf13cJfmgMV+995mLhaeAnR4fjXRFwrZMf5kPIHCWcCTyYU86kx7M6eGVKM@vger.kernel.org
X-Gm-Message-State: AB4q+uGuDsN7RrZfOrOua9hRIpiEv5PhxlJ6kZYpTh4P7m9pnecrFmIF
	jE/QWwMNmXJXGHEkpRM4NCK0KJyoIb+7gbTdzzeJjvtmxptnlyACLmg=
X-Gm-Gg: AZFdTZcVLM1VZ6DdIhm/puEml0hS83fSP8viDEnIDTgPObUgkfMu8DLxll4DuNFsX+W
	agCt7q1kedQ6iVvO338P2dFML6SSKnJTo3zHxb+uiyRkxzX2PbIrceK/CFCi9GN7K6bGtotz8Hg
	c3adUwTtGfhGlXuFzY4wsrwMhiBhKoJUuYJw2jtEqJNTSbrz4VLX2G5NqWHS2HI4Aho8D5hoGGo
	v/K4d4dCXQwi8IqcGqmmG6sPd6MeStKerwqQkI/rD9ru7xw2NoHPu/hh3KuIsmopP0IJ/Ln9CFd
	vts45I6yCSWQWxrXqSJTmybwW7BzzBRomiAdZ6xPdTXuUf+scZTyviDHiv5Ml5HDV7lNXM1c1I5
	DtRBAJmGVp5fGQhSsfCX7zWbcLfMwu7HJtE5OpnNCGvXpfYjRV5r3dvkh4ifSFL/3QHvwSn1GkW
	ekLQ8HzrF1mXvaoijT4nBvfsxZz8nCIyhg7Zwxm/FZSfUjrssG8zPi8X2xMeLldtc164rmglUFW
	WH6pg+Cm5Wmkfsmnna8jII4k8ilgEQrxhaZij9/BmLfL99IMDlFcXcIeFDlilHw8UivkNf5MzUG
	7KUy6oqnUibbIgJQUKzxoWZ2FKs37dBOFam/S4RRyKhVGinErzCiGoi3ktGohPfM33yDM8vPhU+
	YEUtpr7wA6G/S
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr17856755eec.24.1798227188892;
        Fri, 25 Dec 2026 11:33:08 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm16488229eec.7.2026.12.25.11.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:08 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] sbitmap: Fix out-of-bounds access when racing with sbitmap_resize()
Date: Sat, 26 Dec 2026 04:33:03 +0900
Message-ID: <20261225193303.970026-1-malhyuk97@gmail.com>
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

__map_depth() uses sb->map_nr to find the last word and returns
sb->depth - (index << sb->shift) for it. sbitmap_resize() updates the two
fields one after the other, and scsi_change_queue_depth() and kyber call
it while bits are being allocated. When the bitmap shrinks, __map_depth()
can see the old map_nr together with the new depth. The subtraction then
wraps and the callers treat the word as almost 4G bits long.

With a scsi_debug disk, root switching queue_depth between 192 and 1 and
uid 1000 reading device_busy from sysfs:

  BUG: KASAN: slab-out-of-bounds in __bitmap_weight+0xc1/0xe0
  Read of size 8 at addr ffff88810166d300 by task exploit/76
  Call Trace:
   __bitmap_weight+0xc1/0xe0
   __sbitmap_weight+0xa7/0x1d0
   sbitmap_weight+0x18/0x30
   sdev_show_device_busy+0x18/0x40

If the last word is full, sbitmap_get() can also return a bit behind the
end of the map, and freeing that bit writes out of bounds. With uid 1000
reading from the disk instead:

  BUG: KASAN: slab-out-of-bounds in scsi_device_unbusy+0x171/0x310
  Write of size 8 at addr ffff8881016bb340 by task exploit/113

The per-word depth that was removed in the commit below was never larger
than a word. Calculate the depth from sb->depth alone, limit it to the
size of a word and return 0 for words behind the end. Both tests run
without a report after this change. I have not tested kyber.

Found with an LLM-assisted code audit.

Fixes: 3301bc53358a ("lib/sbitmap: kill 'depth' from sbitmap_word")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 include/linux/sbitmap.h | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index c06c4bd..b3a7425 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -173,9 +173,16 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 /* sbitmap internal helper */
 static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 {
-	if (index == sb->map_nr - 1)
-		return sb->depth - (index << sb->shift);
-	return 1U << sb->shift;
+	unsigned int start = index << sb->shift;
+	unsigned int depth = READ_ONCE(sb->depth);
+
+	/*
+	 * sbitmap_resize() can run at the same time, so @index may already be
+	 * past the end of the bitmap.
+	 */
+	if (depth <= start)
+		return 0;
+	return min(depth - start, 1U << sb->shift);
 }
 
 /**
-- 
2.43.0

