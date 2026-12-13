Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129256;
	b=K1jwioZAy9u+D0cLv/7tTMST1SZUxPpyJrFYc9vQePh0mbXnR7tiK/Ae1atxMrWi9aef
	 B5DBbeDST7DjvhPaFG4j7HBgeFr/kdV9vQiTPfM4qqbyKUsSs7m2EwOhLtGvIk1tVUVBf
	 fbFjmDHsIz1A+twQO+JXUalIIzxu83l8DCWk6tnbU1SHD1VYvDCM3U/TeR0Cjv1SOguEI
	 ++BPI29PfzhoWGlLQPsWvKawnxHPwZCVZUITbngrccz9Sjrbg+tknln3mkojolVhz0jMl
	 3S2J8c5lzzeGmdz9LAWrTTZypJLizrtti7hXAN/iqOyW8+HOtLkjoEhd2vMHii+oTSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
	b=McwxGTU6ACsU6gYpB9GnfhtUxW0mTkdFjeSCO7ILaoplc8vYqtpJfK5VwCxttGWPbrzo
	 t78eBvy1njIAY8BoZ9L7xJW2oVgJjQC+8iQ5OPp3u/t43CPSZaqp131glb8z0ZCZkiygi
	 BGDK16peZc64+FfibQU9PddF8qRystHuQJjTx9RDZH4Dwk19vKtAJLxrYYzDr44y9EyX9
	 +R1WunzO29DZiwxL5jpiBPCHFC8ILrSJaDdrhHshOaH1BLccNjH7vNDpwVCESc38LbOQy
	 BsyhwVmpVEyhqrLeeu7/kNAEZBzmIILAXBVx5ZJ1DWapeEWYxxYdCVuIul6R/BZhsrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iAjAhHFU;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC68B606A685
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 02:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC68B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iAjAhHFU
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d846e884eso15204331cf.2
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 18:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129255; x=1797734055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
        b=iAjAhHFUxKv58x9c2UAb2TJm9LH5TGOzHEdXvoHxC6Mal7FyUeVd+BLLK59wHhliYH
         jTndHcHMoS0icsHQqpr9nHyLeJi7rreUF9oggWCOBMIs4C6eQtegqeI2jyrW8nBk2GlK
         MekcrQMIfnpt47gRGO81h6Z0XiiXJ7eEw8BD9SDWmHgJHBH5tKXhYfKRm8CAM4+BGmHK
         XZRijCUgB6ea7eIvOc6ZRmWqFhT5OYzb2IMV+FgMoE40H+XVVtok7horlXOSUWfnQV2K
         D70P3/LSutgp0q5uz4ueRkbQN+GIhG6Vd0e+8plizOi+kG+ZuRrnedy5hEX2OeDhmv+Y
         6vuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129255; x=1797734055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHZhCzt/Sc+KlxVqu7hTMToIlF53u+h/SfKi8SNhZT8=;
        b=xuzZb3M1hY0gbLCeSOuMYNRnn6iwg9TW6qGEZfWOswGo8/quUOlgO+KVuG5IKRbwkq
         UIifTfHSUTyVfOjeGD9y4ZNfvAFElbyJTJHRL20bEKpGX8u/CxKQiU9BjjcywgjVMSbe
         3zWsV6xlHvMt0GnwB1+nH2G6VKdTsyWGgCID3VmP4SHmBouJEqbL85HDWF+td+pgQpLa
         UFU8ihPB5sd1W2bA2JmWrp53VXB1QTgXE2/ZAO4mRorbol3NPqFFh+l+SRNYnuMXa2Hf
         vlJY7gsAed5ldcDyrhzgj+mpIVdP28NxuOW6Ugoz2fvD0ANvcpmZtGK9XIEf+3W71RPn
         SJfQ==
X-Forwarded-Encrypted: i=1; AL+hErF2790HZz4t5FRXcmpzTeChzm9fONKadAlCpYdy9A+AJiOKDMttzzzPUbjaswYn1zYaRjNikHSAt3jJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9uf5dJHpZHiyE0B0zMSXorzBeiXkqAiRQQszEyULiXtHsj3Bkz
	gHergPmNHSf+uPGAtvt2ilBSU2W0PlJ1bItgJ3IOkUeVxNpS8m7p7Fo29dMdK6Q8HOQ=
X-Gm-Gg: AZFdTZcoNKirIUqvwxYQygVesOVezMdwHNZVizc99/IdpN67jLiyFdlZ3ZaIxD4RT65
	aERC0B/ESAW+Tqft0GHC4HByYlI6gFBD44aNkpxpUZ9F0zdcVMB44ZFWAw8jvoVWNPAcOa7XK1T
	gBPl9S5Fkz9zhVKgqT87lEEw795AzEDj8aGoeoWaAuE4q3aLeU+5NVaQDNB5TJe2NkkE8uNWN3e
	DS4EbHOVJPvHzaLI4kGeEbC41v/jwb+Up9hXcNZ3xl8zAH1l9lvLHJRJVrBCQDLl0cQ2XbzWRmC
	ahwOMSeEesdcPwTgL/iW2QECIazYtQar5DNor2+uk5+kXKiSlaMw/fZzS1titKAriAVcqrAf3Pa
	jKCFKqtHYQjnSv4ZR6aaDvv+5hIMWU3s0DyLhW03LKpsTKc+VvJ6tB5X1HiHzu8HyNF23vyGjAz
	Hf7532WyHu/pn66rHTXp3ntldwZeBRg516XfOTfs3MO/2CX53NK7e9E2uno0hUxMHBdRVI+BmDX
	0Xh+7KnRxhH5iNdEq/27dUOiwe9rJpJixF6x/In2+i2gj8XqgqPo4AwrRRCg697YPhnGLgZk/V8
	eL6y84HvFAQo/pTeCEkKrjRABz3Ys1tRMQQvnjXaejHe3OGYFaTZDF8GduNT8Dm1OGyqUu5y1cO
	jLDhK021QLo2skuk6CCX7oiM=
X-Received: by 2002:ac8:6190:0:b0:55e:ada1:bf17 with SMTP id d75a77b69052e-55eada1bfe1mr25958281cf.6.1797129255018;
        Sat, 12 Dec 2026 18:34:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd7a40bsm4598211cf.24.2026.12.12.18.34.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7.5/scsi-staging] scsi: target: core: Fix the MODE SENSE long block descriptor length
Date: Sat, 12 Dec 2026 21:34:13 -0500
Message-ID: <20261213023413.86839-1-bugs@stellman-greene.com>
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

spc_modesense_long_blockdesc() writes a 20-byte header and block
descriptor but returns 17. When LLBAA is set on a LUN with 2^32 or more
blocks, MODE SENSE(10) overwrites the last three bytes of BLOCK LENGTH
with the first mode page and reports a MODE DATA LENGTH that's three
bytes too short. Return 20 instead of 17.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: d4b2b867193c ("target: Refactor MODE SENSE emulation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 368c8aaaef5e in arm64 QEMU with KASAN: LLBAA=1 on a 2^32+11
block LUN gave length 39 and block size 528900 before, 42 and 512 after.
A reproducer is available on request.

 drivers/target/target_core_spc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index 904e9a6b0a1e..e56d3b980dc5 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -1045,7 +1045,7 @@ static int spc_modesense_long_blockdesc(unsigned char *buf, u64 blocks, u32 bloc
 	buf += 12;
 	put_unaligned_be32(block_size, buf);
 
-	return 17;
+	return 20;
 }
 
 static sense_reason_t spc_emulate_modesense(struct se_cmd *cmd)
-- 
2.53.0

