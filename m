Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658260;
	b=Iw+vbWVlHkk58zgXYlFGFYKvCNfqRhTfVYF56VSJ4vNq5wiaUEAE0TdPOla+DqmjDNkB
	 OajCOaW6XWlpJlaRtrekh+W6EFp+Rn0MqZsMjDFsKoVjDvTh+GEYmSieGsF3ExHSk4J+X
	 uPpjpnozYR+e5PXBwR2/8SdSwjCe5HGEMEgWhTy83lj+mCE+pwNzEbgENpvR0H1MLi5hG
	 4/4gBQ9+RTRMvZ46yPRdC0ip/EKCwE/t8M910pP7+lsknztaHVyONYyRZcdkmoVYUN5rF
	 aQciiWQFnjqxkGZpFxLPYaY+jfD5vjdSAVc7yQv3Ff400YSY4mv0qcPULQmMl+/OyKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=xHgwn/Ly0KEYA7PBMFkGjrGTkJzw/z7ikBPPTZKBoZA=;
	b=LRiG0JUogvGQzPiOlwAQG92WgVbwWXFdsWZm/6dsuyNkq3kXE1+RfrRDBap3eM1jUXKG
	 qnjzA+3GlKjB64qZPn/ih9F0cTkuCmZ2P5CNe1ykm2FrNA2LYrfY+BF18JC5YC7q66nGV
	 sRfsDPqRW8ZAwfXiS8+FDqs6VNN8WimPA7Qa+XsV64ai8RkOBIts2oUkZgWgOZyswfK5L
	 l9o3S9aholD0AXGDH2WKK1cQ2RIJq3r/48MDeXsVqOWyEB6BCkRIXh4NUfFS2R/bgHUFf
	 s1RkS0ot+mDha6gLQd0qnt8op2w9azHiweeikPwXVxINDZm86AkBU+FemiLJenyMFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I7baDbYP;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113AF606A31D
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 15:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I7baDbYP
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2238295a91.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 07:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658259; x=1797263059; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHgwn/Ly0KEYA7PBMFkGjrGTkJzw/z7ikBPPTZKBoZA=;
        b=I7baDbYP0HJFw+7vXJ0IhnCLwv+9mXc3f4Vq8z2wQjZQmd/G/2cBIT4LZOqegEUcNb
         OlwhJtGezb/+uHvMVxDK5Xcch82e9iqNcGCw57p0hSmURCxfJxGkZ0QjsdFGT2HPW6Hb
         e9EVw/2y7tpO+eJUs6I8Th636iqY9zNjBD1i2NTcPX/A0eDCCadf/UtQIfU1FSFt0+tM
         P/gkUBFLJ4OcrNPjv8RTQwuWgwlhvyXMB27MUdRIE/CZqfn4XL4G1QPw2lPfHyNpYzgO
         mKfqmlLL3fVhP0Po0sPyP1oE7qbqbHJN2dYek5IPWCghblOmvz5KtI8HgVnaiA0ugVn6
         qFVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658259; x=1797263059;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHgwn/Ly0KEYA7PBMFkGjrGTkJzw/z7ikBPPTZKBoZA=;
        b=CHYe1iNsuhdVC0DR2DKkAGLxK1XyqzxyKGOR16Qu+0D+cafx3Wm9ttSkkMvwrHq5Ph
         Y7kVyLJV5BaapgkXiqTbcexfAPr6vtet4iuzzAi0ZA9Y16q7NLrX+57XS5wN9vaC0X1R
         fqlgu7mW26hCpGJO5KJLQmdNIarrDnuRsVsqgRa/NYDRrsTsNfUn44WOHdEdaZSTMAaK
         J0F3vxdjd4rZzxAW58r54hr1epvpz2l+Uf2FsRi5NzNxu+yQdCb0QVz7A5JYw4kcszjh
         7/ZBn9R5B5egVZZm5dTCxvC3JmH5F7QrcO695Q89oHDD+4rJSBuqHOG5N5j8rcM4GOo3
         bJFw==
X-Gm-Message-State: AB4q+uH0RQdFAT+FGxt2s3uFFJzkNdjeY3FlDDc6ilK+zlT9lAGBZjMV
	Fei/PjE8I/XNAuEQJzPlyoZ3O4Hn7APTw22i15X0IGvQ/TpffuZYy0S5rskTTDa8
X-Gm-Gg: AZFdTZfcwvMCDSPS4VPOmZyO5auSCpXnfgfi/ODKrR+MWKA7PfcUgEpog2AS+G1PH7y
	dW+8abKy6KWPd54KI2GqbDxINXYBLOtZ2OOcsSlfZWchjj6ExWL2q1RzRmcdkx4KJeGK7lNHZj7
	+SnazyZYEXbezhBfZyPLPx3XRyVZD0ionmx+vjEv8lkYUOKTSKvXmQ3MuxQU9pkDpDkzaH/yJnJ
	JYgwuoDiIA3jL7jrt1JqBfvEviOf7LhCv1CzliJdqNkMkZfAgjduD2YKLoORo3kgHu1v6ESdLJ7
	CoGLV45G5J+qs8YrGtavUu2xoKmOz7PMsboFansKICuytpLlD8HdSxkzaQpe4AT8oYIC5izk5Hv
	1TwEcPcWdaSVsX7K7suT8EvXxrSZFinZXUYn5JIznYKn443Q4QwrUwgrjEAHuFFbyUfwU3JuixI
	DZZphW2OyoUPJKhM+88qd2ZYLmV23LR54cq7SjDbknRkqPhAdQsWQm+D7TI8r7Fcrtbje2kgTOp
	YRydRZLQBMURE7h+ZTKgF7wZanwcZ9BnrrqvMw0obDL/kPo3q2h4ZTyCuvU2UhZPmOSLyHiSW9N
	HBC0f0JXIKAPIQ1eiZc0y9xL1fOuYaSBpPqLuS4q
X-Received: by 2002:a17:90b:528d:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b5e0619995mr6417398a91.12.1796658259204;
        Mon, 07 Dec 2026 07:44:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168f6d43sm7587159a91.4.2026.12.07.07.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:44:18 -0800 (PST)
Subject: [PATCH] scsi: aic79xx: Free critical_sections in ahd_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Hannes Reinecke <hare@suse.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:44:13 +0000
Message-ID: <179665825342.1185873.10052911793548071294@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

ahd_loadseq() duplicates the critical section table into
ahd->critical_sections with kmemdup() whenever the sequencer program has
critical sections. ahd_free(), the teardown routine, frees the name, the
SEEPROM config, the saved stack and the softc itself, but never
ahd->critical_sections. The only pointer to the buffer is lost with the
softc.

The buffer is therefore leaked on every controller removal or module
unload, and on a failed attach that reaches ahd_free() after the
sequencer was loaded.

Free ahd->critical_sections in ahd_free() next to the other per-softc
buffers, as done for a similar missing kfree() in commit f305a7b6ca21
("scsi: mpi3mr: Fix throttle_groups memory leak").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
- f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing kfree of a driver array in the free path)
- d1ec20a55f6c scsi: aic7xxx: Remove unnecessary NULL checks before kfree (shows the plain kfree() style used in ahd_free/ahc_free)

 drivers/scsi/aic7xxx/aic79xx_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/aic7xxx/aic79xx_core.c b/drivers/scsi/aic7xxx/aic79xx_core.c
index 4abc7948187f..b0265ced36a3 100644
--- a/drivers/scsi/aic7xxx/aic79xx_core.c
+++ b/drivers/scsi/aic7xxx/aic79xx_core.c
@@ -6166,6 +6166,7 @@ ahd_free(struct ahd_softc *ahd)
 #endif
 	kfree(ahd->name);
 	kfree(ahd->seep_config);
+	kfree(ahd->critical_sections);
 	kfree(ahd->saved_stack);
 	kfree(ahd);
 	return;
-- 
2.43.0

