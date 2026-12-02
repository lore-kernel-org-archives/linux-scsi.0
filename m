Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184922;
	b=wkj338HGcVb/gg8Dtg1ENii1n8ic8DyPm5tqkHAbXWOJ07n/58wwt2Nb9zWEcPjD2+5v
	 rbNss5hqb2UYoS4DZzu+NDDIu3TdmwBZNJ9i9nnasNPC/3Jst3qCZQQ8KkPErzfepcyD4
	 MADYFwYjVK43VOL16BUuKe8eROaQj30zYKP7yyeclA1k+8L6Mjayipi5+9CidbkQWcCK/
	 hCwtYie23tyCLe125y/1Qs1JK/IJSjep97otxIRLvqw3WMPbpMlU/arvVrPgcALxllQtx
	 3oXoRQOeBjI5AnTb6w4xITx8o8f4GK9WxkLhu4PcubscBvw8oO83NgjnADHJwZuNvGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
	b=P9r2ibaChA3mn4hPFdyjRNvji9QleZGDqncm3mwerzw1Dd+DPOBf4M6j7LTbxdhBc/AX
	 qGylXAZzN0sXjGtvw8O7a00C0Qt5ucZeJ8Ku0XoNUG+hfpgp5fhcoBk7TOdZZzv/31TLd
	 1WkYJD27n8V9rOP1EgCJOP8DtVHpPtUZNCFqNGzupFCRB+Nh+OLqVwSq2cJq6ENxTw4sD
	 exal+uISYCO6ThK0f+ERwxx0cv+aqDOtuJJVBuu7cK5IMXOucifRLZzu/J0jm+wz1yema
	 SP5h1jitSbSIZkVcBrmvMdmLJWT5hvY8dT57cYOdVhoPLs9ySOJtcPC14ShWrScNzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095A6606A327
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 095A6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b563e32936so8165388c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 01 Dec 2026 20:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184921; x=1796789721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=uS6K4w6loct/565pk3GqST2ZEzHfgKPAMFIz/fNglPfbhNbUO3ChPVv7xg3OaRrjNi
         OSgH0WaHkKJpmytER9ufpwBRALn4c1FP/ujAHtiewVxMKqj2Y8DGksQ5nHSVdzqeu85q
         vGChjTPjkTngSb1xTE2Kumc1ewQ03eyH2wELr1PV4oaDdovKnbWB7rx1G//ePO7t9O7R
         GIZ1q3MqsDio+Ye25cYbTVcjJY2VnNl6s6eh6ylsPazwWsyU1DyPQaQRHTopyQfGtDjJ
         iulF265nyiRV3rXeLh08SqL1RuCzr56bZ6TjcWYHI3k7tfEhi4JcA6vJShGqO4Fp5N9A
         ZoVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184921; x=1796789721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=ZccWT20IkTeXMk8AFyjeafuAkwAo2LZtdlznxrG5qcivG53Pq+QNvjEIpfed7OFzit
         v6JDss+xbPIBZfswRwPYOVL/V6EQoIw1Ti/2rOvWiRX4TG0KD+5v59wVaPne3LTHQR/O
         oOgYhu9qu8T0arA7whn2J8EVM1JihPYqQwj7H3xJYspb9BJv9bDrddbUyC+Hb7YTOGeH
         1MeUq1x/nVdK6cA4afbAqcW1EnAMNkkXCkjx/+VB0jkst6HovaIjzYa+nxync+t++K3I
         mUa857Q1K4yJepvlkh75Afw1d5mj+M5jFjokHAwJcQkhxEDqHSyhjPWQmG7c8X0PPz42
         WrQg==
X-Forwarded-Encrypted: i=1; AL+hErH0vxpqSgnKOUH1sKTQMfG0S0RH90fKxNuVWNZrpSfEdwY0ZWpisQql7s7uuv3Y/OUT3WxfOs57Il5H@vger.kernel.org
X-Gm-Message-State: APuU4Z8A/8JOujn2CgNvUXCfmz54+poHgCdwx/iXsBzPvQK1OnCXy+3t
	RZqQgLkkqasc73XXv34p6rKabCdcMjjcsSNg2aw77TQViE2k+TxBNgpA
X-Gm-Gg: AZFdTZeY2hgOJU/b5sfmjsU5yz+yf7aunOQxX+cC5u28TduUFRM8KO4uEa5IY4nCwQG
	TV1xaN8FKgI3wp9leIAu94ImE/hwi4QjRDIJYaRhwTJdwvQPoGoQTHJtCl5TFV+kIdGrZ9JfMEs
	7dwZR9EjZwJYyKc1C2RhDjQQBwmRzrXgYOwY5A0kLPh1mDeUNKjDJy1T4FG/NtCIRiVpI80RawA
	59GRStjFQSm9landQZzi6SfJ27CldqM7RPDU/0lzk4B+Tv7oeSIdWl3y6u35RVz3VF3SRtcHXZj
	UN7dbpvs98V7OYIQUx3n1ewmmrYTYD0PoV5xeVdcenvmh4lKnV/Ean12GNPikgEcVDI01ppYENm
	+XA7I5M0KdQqmUK4vxBYd1FTBp03y1S1iV8eQJOKdRNXwDJ0R1R7BI5UyP6QBzn5cF6SMEvvqkW
	XNi5eZrJyMHGKlgMgOhvxjjdxlQu9qfhxpzHvOCRwQVtJAZDu2M6c4GEuG2YePdJYb6ysGuhh1j
	Hk5+/X4t4yZ/ciUK4f4u1KZIaVZDrDEQAAoJa4bkNkwPVwGWIt/xzU7LPve2bnxTI6N1dsQjewG
	9STO7JrGldu7UlacYDgRSVV32KjK889D9ZIqGAMaHU99QeFJvWqal6+mjgjYcqzpSLRXF0DR+YD
	cy6Yr
X-Received: by 2002:a05:701b:4583:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b5569101fdmr35904709c88.29.1796184921015;
        Tue, 01 Dec 2026 20:15:21 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:4424:fefe:cb76:64c2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm35392111c88.7.2026.12.01.20.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:15:20 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Subject: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
Date: Tue,  1 Dec 2026 23:15:07 -0500
Message-ID: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In sbitmap_init_node(), if init_alloc_hint() succeeds and the subsequent
kvzalloc_node() for sb->map fails, the error path calls
free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.

When a caller tears down the enclosing object on failure (for example,
scsi_alloc_sdev() failing in scsi_realloc_sdev_budget_map() and calling
__scsi_remove_device() -> scsi_device_dev_release() -> sbitmap_free()),
the dangling sb->alloc_hint pointer is passed to free_percpu() a second
time, triggering WARN_ON_ONCE(1) in free_percpu().

Reset sb->alloc_hint to NULL after free_percpu() in both
sbitmap_init_node() and sbitmap_free() (consistent with sb->map = NULL),
and also initialize sb->alloc_hint to NULL in the depth == 0 early return
path of sbitmap_init_node().

Fixes: c548e62bcf6a ("scsi: sbitmap: Move allocation hint into sbitmap")
Reported-by: syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4138704b4276d9a57251
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
 include/linux/sbitmap.h | 1 +
 lib/sbitmap.c           | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index cc7ad189c..620480e33 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 static inline void sbitmap_free(struct sbitmap *sb)
 {
 	free_percpu(sb->alloc_hint);
+	sb->alloc_hint = NULL;
 	kvfree(sb->map);
 	sb->map = NULL;
 }
diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 4d188d05d..59879e27d 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 
 	if (depth == 0) {
 		sb->map = NULL;
+		sb->alloc_hint = NULL;
 		return 0;
 	}
 
@@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 	sb->map = kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node);
 	if (!sb->map) {
 		free_percpu(sb->alloc_hint);
+		sb->alloc_hint = NULL;
 		return -ENOMEM;
 	}
 
-- 
2.56.1

