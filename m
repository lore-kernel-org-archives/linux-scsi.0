Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363272;
	b=v0nhfeCxH3Oicno4jaLQ/fETXhotTmZCJlJJ7RiuRd86vKIE+QsBO0VGdSN+SK4IKccQ
	 DEMHJ7m/k3uqG5HiZZci9ccqDfqTlDOC5791EweQF+Sd6cHUlzcGImM9siwuh89XS8DZw
	 84LU9rJm0cAN9uXj50aAFg36Wh4cx8dxZ5tex3TCK8cuiJW3mxX7twT/tqPPMR7DeRypn
	 8NJAE5PU3WrxCY1tJl1Ozlc6rhauKrQLMkJ+4TK7zwdvc4h98G5W8zIG1z3wURvt2gw3R
	 JbziXNayKjZtyKtq3pBmNCc+/6S8pVukAfEttoHl/SPpMOQobrZqrw4ka5BB/kBDaEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMw1uXozxSAm5OS9e/KUHt4/wLtKV4RCzRFDJi9d1+g=;
	b=WrfHtsyDWN25vPKRORuyfRQzHux1979dPBaJI8emAW46K0GyZIdtXqLt+w2Q1s0Aqbzc
	 gYQ8w5vW3wzNBfuOOU/WM+dNNiVyEyASGVATzfJhpetoR6eWLnodSHx4pGmSBqtW/9flb
	 hyEGs5YaIea9Czd9FBq93Z5AlgOVwQKQrTsGbm1nlg5xowXr6ehtwOykWuqh3YoTubRGU
	 yDLsh0FT8Y+mm0FSHDjprd0m3LxTg8yvuI1HCQ2jZKqCu8CA5AlxLoiKa1ZLkFZ0jjCN7
	 tFvcLvzVJXNK6+8yIcjy79KKp7j53lCDMsqHXK/+rVKmbICUN62mYOk563HqjChNC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCdlODZz;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5442606A335
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 05:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5442606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NCdlODZz
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92107df3f13so4093776d6.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 21:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363271; x=1796968071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMw1uXozxSAm5OS9e/KUHt4/wLtKV4RCzRFDJi9d1+g=;
        b=NCdlODZzoKeQoZSHBI+YEWT5HX1L+6pcd6wh8i4wIhDna3d0cFVBQ73slAdt3424E5
         YghoQeKFDT2Gocda0VE0zrKFXas1WUE2+E6qm+5kwMTEwZdH9swYoNylCeKDDCpLz+VV
         wVvDwrbmY0AH6How6B+NZnCK0UcHcFbPHqkSaJCBpPnqk2M4tbTvuJSekv7M7382DsyA
         WfAIPqMWKv0rR+xTXOsNcr7BNcVKqCCPqPQkPiXo20MHVzeb+SKEUndNWucwjXzPJBHq
         2xNYZQLD95OvsIG9i4fndc1SzUBU712h6X8puAQ6pCXgesB2fiPWy7HTAj2VOxGw7ZSx
         fHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363271; x=1796968071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMw1uXozxSAm5OS9e/KUHt4/wLtKV4RCzRFDJi9d1+g=;
        b=vflWSnzPzLTNRtxmjqv17M0D2W+4Hmji/m3QkBoUwpNcWCg6OsOaz2Huwd7Lm0GMJD
         dKr79V66qc1LD3ka4O8mnwK5+IOfcEm4So1W86ccAhUVpU9z3U3RyACMODzE2tUZfBaa
         5hT4hw77ukro2Y1inV8ifqAosrNpAwXrO4BQJGmw3Bl48r0AzV0FuZ6+EYA2HUJD92O6
         kifNncTvI66iXSxegEPMHJtM58H57XBuovNSp1xRKgo9H0xYVhABy/RmEtldoqhsG1Ua
         MZIq0BeV1gPOKNv2wz8YscWPpKGJuqNSVe/hiiOcNwIerGOzES2cmlXUV9fnxE3F0Asm
         HweQ==
X-Forwarded-Encrypted: i=1; AL+hErEXQXCIRXMyMw49cwyLClK1zdYwD7fXOSpm7cWuAZZSfoUsqNOoWwNi78kwkTuq0gq5U4S5MV3JoYft@vger.kernel.org
X-Gm-Message-State: APuU4Z9VJuXf286vuUJCqQ/thMwMhxDo/zMu6SdgwpR5ZFO+xjB2/TFp
	+DDC38iPvWcIbxVshy4i4aC5NiyEnL8y25LrKO3Ua1NetoaPiEO+pR947h2MKWNcvA4=
X-Gm-Gg: AZFdTZfPVXiuLrRIbKlyoZ11aGtOejk5qYBg0LYXFdOgxo2KkOL4Ja8jpWEYufuZqIA
	Jzbw/mxdCeWPs5n4dmi7rNgz5/q1trJclbanDXVbB8v2KKHerAvWue7zO3/968TGhACVuNflUQw
	lsxkcWdrOWo4ppuH4FjOYw8gT0E4cwn9UgxmKJ4u8rFijuaLcyvJuQsAlZ6aq6ln9CkRyyJnIEJ
	h0NLPK0G+BAhTOU8ebgK8CvyuAT0MKYQVzvZBwwHTpUKkjDRNSWWUyIpDr8qr30Rh0TyyzV9w8j
	YZbsau9ToVdj+fmXm7PBNKg4Ar1RJQ12oMQnAAkdZjgTVFjJHnp9QYGdikVK+mN9jT/6yiWn4gn
	vmr4xHqSguJ1duh+vNzNdbz+r5nUxEBPfxeTpA5Csxo6TS5qdGQaauJqKYAh4v3zgjwbZ1/q335
	111g67LPURUijeepTKyGtbvH6s+LKUB+pq8hxCR7spY2pGoRKgrW69h5mOkD98Vkoe9+QYfN2Lq
	enQjFPdo0txqq04HZCzaoXjThyY2utWTdUdf5winiLpF55IFu6HvOdF9q4ffdO6fXQgUPuo+7jU
	vTUvs7xuav4/ir9zJ1vwnBkBgJV7aHjRttbjG4OFzQDTQ5sFrgu1rzCfewaZxF1cIMdKH1okp3M
	A
X-Received: by 2002:ac8:59cc:0:b0:542:d089:7b11 with SMTP id d75a77b69052e-55e38fa7ba3mr12918091cf.77.1796363270943;
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627a5sm14788926d6.10.2026.12.03.21.47.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:50 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Fri,  4 Dec 2026 00:47:47 -0500
Message-ID: <20261204054748.45560-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054748.45560-1-bugs@stellman-greene.com>
References: <20261204054748.45560-1-bugs@stellman-greene.com>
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

In iscsit_handle_recovery_datain() and iscsit_handle_r2t_snack(),
BegRun + RunLength is a u32 sum, so a huge RunLength wraps and passes
the check against the last DataSN or R2TSN sent.

Do the addition in u64. This changes existing behavior: a wrapping
request now gets a Bookmark Invalid Reject.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: no code change.
v2: https://lore.kernel.org/r/20261202165734.51018-3-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP): wrapping Data and R2T SNACKs got a Reject (reason 0x09) and a
following NOP-Out was answered; valid ones were retransmitted.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 312e0502b9f0e..3562e9ad5e4c8 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -134,7 +134,7 @@ static int iscsit_handle_r2t_snack(
 	}
 
 	if (runlength) {
-		if ((begrun + runlength) > cmd->r2t_sn) {
+		if ((u64)begrun + runlength > cmd->r2t_sn) {
 			pr_err("Command ITT: 0x%08x received R2T SNACK"
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
@@ -407,7 +407,7 @@ static int iscsit_handle_recovery_datain(
 	 * Make sure BegRun and RunLength in the Data SNACK are sane.
 	 * Note: (cmd->data_sn - 1) will carry the maximum DataSN sent.
 	 */
-	if ((begrun + runlength) > (cmd->data_sn - 1)) {
+	if ((u64)begrun + runlength > (cmd->data_sn - 1)) {
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
-- 
2.53.0

