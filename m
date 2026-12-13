Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129254;
	b=w3wo3rDoVx0HWq3VSK1KIN7dTq6/83yP9iaDpX1aWquZ3uevWEUWJ697F3ptfmVVEDg3
	 7Hhu5Hb3Et5Ep2p5fnynVtt9cfJT6BWPIgIUrTvTPHhUuveHZ+mEkkffdQhlQi1M+7rgt
	 bXuaPRPSa6jKLdnzu6Ngg4V0zmfs03AeALcGGHH3xYWmlS+o4va2i9hMZ63hIx+6LNjyh
	 Aafsc6460LyPNm2K4RtHJt7Keilihilz2avnsbQxzH+8aE6GDAHqoQXfizXfQDYbripWC
	 vGgbxwL2WAndb/vbvYmoN0oyq+nY0rM6iMHDNwvt269JkVj0jcEgw+u1Z+JmxR+2Qfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
	b=JExo2xFGGXZ2H/2Js+hQmKi672N0CbibEtZla6TvL2pD7MQ4RRoEmtpxgYVBySZifjEG
	 uZthA7a9ei5JH0w2hn6jCRgArD7ZZhZqHazwRluBFZYE/fQh387bWM23yKxBEIH3US69+
	 2iAhS+uk/j1x1jFotCb3il04r/eiNRsP0ww2JsUdQd84/qAn/Qqo8zC+ihdHCfaQunz8+
	 /lcUKwXydp8nyT/sQHgS2EtSWww4NftYvnJ2qezU2UR2at0IlLC25iRvwyUlR5PlXdRu2
	 JA38X6I6ndhze56NHrXRnT6mmq0LehZi6wlWAC4ku7na/TcIaKRpzN/4El4HK40CiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CxU5Oxkf;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B96606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 02:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B96606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CxU5Oxkf
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d59aa5d2so14202166d6.0
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 18:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129252; x=1797734052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
        b=CxU5OxkfPu/+1l31IArnCXkO2ivfM2Qj7NpZhpMubLML5gxcVnXxkUq9E1uIxA/H/o
         oNAQpeUBDu89kyYkqNpd3AegvKFHEN8grTynB6GZI0MsXltfQGdjffVzxgTUQB2Vo3Ne
         XTtnixWLm2O5puXRJPRFNpxmbwdwa+Y4LoELV/OtMfc8Db468+VDX/9Nd6nznt0AfHgs
         cMvD/Zd5tvNdPoFj8GuaHDgXAd0ZJgkVZwx44gVU5TA+qQL8lPE2EO9mwj0DABp6iZP+
         ZxpIrj0E3Kg6FRAjH8irMNSmU6+UQ6yS3gEG9nRtnRhLp1k4HUBeXmEKcr28IrOO+rNu
         2Rzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129252; x=1797734052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6EoS4wK6QJQuNgBWcJ/SxbbTCiDopjOjOsu6QxD3VQs=;
        b=NqbsEp4jRLgZ+KcBlMVcDyhEjPjikJ3U8ui8P+rT3y+3/w0TC7kbJihFextN/7mZJ+
         nFTF3rqtQF/bjytnGd6Du8fdXT352xl1lMSI6YM3Zm3x5IRULJJwuXRAR1WV8GdSQhVq
         9TZ0s8UhgValo/ghWTaqj4r7/AVDRJHoL/5fh1EPxqBdotEndmZtJ+kXT5sjNbZtoV3W
         2xXlMvt14ShOAiWpIprGgcVHZtEeB2S99SrKau+jx9qA77DnYdArCFHAaex2iRDH0j47
         awG08qQakDA5w9zchMICDyO9V3QWGFHaYFGelMbuWnykHLOLdlbMmthIYB7jibDSEYZ4
         oArA==
X-Forwarded-Encrypted: i=1; AL+hErFOlUhcOMNU6U5nAJwHsenozHPIxixCauGzTRxOzAROTEX58+xxzjlw4zKWEKQ+JsT9SPUlYyrHtsFe@vger.kernel.org
X-Gm-Message-State: AB4q+uG/hRnAFvJA9pv50xE3FXrldlOOr/WrusjsNqUX5HNy72HQ2MCw
	3G5jtnBuXG9HNQb5tH+lWV4qIViwCRCY3P+4pc+xrK9nUMKETa0j5UqD8tAZhUPjJuY=
X-Gm-Gg: AZFdTZcJOb4jxCq3unQTtPRfz0ip4Sf9szzbqvPxHTsYHgzMLWPvdVtpQGpJEwOYNru
	rsyssFV8IdOG/n2UfQfR1x3+H8UxbCo+80bCJO/IGn2BzX2hGJd/u2animj8ES4MXQFpLt8n+QL
	frKaVfZ2Ij7ZUSNrLm9P9F9IlYNX892wHa2FMA3SFm0aXNlyu+W2QQ8WtRVD4yXW6QqlAgB0x5A
	UTtQRzCs7bc8YH6r+QqtqJYvdAJiOyEZlZproi3o5TgPaxvEpp7/NIXJ/STC1q4ugx7+a3G4s0R
	uORx/re7fLFkrH+AOmQn1HCy88ytkh2d7AhDadbyc3XaUeUclnwu77lyVDzCtqoimy72gfcpDU0
	HxqVn+cWypGpMHN/uwYaL/bPDIzf0ncsTpieftHrRK7EeryWSJlbdUAm6S3r2u4yu8+3vwk4KT8
	ydc3crqbcsZJ2R5VJC3fQWWS9T0S/mUVTfjC8Uw6dSZtyFoZJhuxmrDgy3UfHRNO9M3XO0Tzosi
	Q/ivUNrkc9TZHFBl7EGJSD9ynErHJNsf5rTi5EtIy67aSDR98b1nc+7dfBTqAZpR4Fm48/ZtfWf
	T7Yhzjbs6mw3vESCprTxODIKgSkXSCdylPtiSi8r3xVwTNGiG0am77bhHCxVKOsD0qzKc7Z7cGM
	Lxdc=
X-Received: by 2002:a05:6214:19c3:b0:921:d246:a90b with SMTP id 6a1803df08f44-923fc061971mr45877916d6.21.1797129252012;
        Sat, 12 Dec 2026 18:34:12 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924075d65b0sm4214296d6.0.2026.12.12.18.34.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: Gulam Mohamed <gulam.mohamed@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH scsi-fixes] scsi: target: core: Bound identifying information to Data-In length
Date: Sat, 12 Dec 2026 21:34:10 -0500
Message-ID: <20261213023410.86818-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

spc_fill_pd_text_id_info() uses the CDB allocation length to determine
how much data to copy, but the iSCSI expected transfer length can be
shorter. This can cause memcpy() to write past cmd->data_length in the
Data-In buffer. Limit the copy to cmd->data_length.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 7011e8aafe8c ("scsi: target: core: Add emulation for REPORT IDENTIFYING INFORMATION")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 60a37fefc2cf in arm64 QEMU with KASAN: a test-only probe saw
byte 8 change from 00 to 41 before the fix, not after.
A reproducer is available on request.

 drivers/target/target_core_spc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index b70e81af867e..4f0a909aa34d 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -2361,7 +2361,7 @@ spc_fill_pd_text_id_info(struct se_cmd *cmd, u8 *cdb)
 		return TCM_OUT_OF_RESOURCES;
 	}
 
-	memcpy(rbuf, buf, buf_len);
+	memcpy(rbuf, buf, min_t(u32, buf_len, cmd->data_length));
 	transport_kunmap_data_sg(cmd);
 	kfree(buf);
 
-- 
2.53.0

