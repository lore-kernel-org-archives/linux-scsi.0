Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230658;
	b=hQbWxy3dDu/crfmCK1aYosBdldIpxXP/5IAcNQuIZ3InupbQ41Z6otlEaYUL88nvmTVy
	 64Vth61h2f3SZ4aM9IO/XLHpXES9FGN5xlzUdNgvCC3nkk7jZrnYW03v+Qiq8mOoR7LMA
	 9TLYXIayaU84uTGRbC0VnTv/HoAC8Lh+NjXETVjWJo5Rap5dH1pivI07H6s4epzIV+lLO
	 SldEIcTXA2nEN/KLYyAuatTl+I+fLhVsyp+l/1yg2iJxptWZ2l17VEj4w9zQpUsI+eDO6
	 Y3vMwdg/3om3Z0YAFB1eVHvUNeltiFvmpsnaSrpxfL5kLpITJnMn0smZ/1VMYqwStmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fsNrO3b2uSZN+ZjYeOCx5Dwr6PfTi217KEjVpTTZep0=;
	b=G7tNI9o1L91FFNHTbV5jIeU3AAurDbSE8gnXpjujdf/KTk1iSTNxumpBCs5OBekXIRfK
	 9No3UryeeRu9nXN5BrCM692Q9qMoyE1bnKtGwGDmB7GDMZ5KmYOC8CY7QRQ990pbrsbsq
	 p9B7hT2cFkKI+Cs/uixf1nRnh7izqRoKhe9ks+Nw8yiFBqnCdG4R7Nwlh61GzAMQZy9KB
	 E8TqvnPTTbPFl9sWZujLJlTArM2gOpUbUSvoEO2UDJYZinTF1NyzqkUXpv7Z12fz4eybh
	 ZjF7+iwJx4D5KRnaYozZKY40suB/PtyS2uYW9ToqwiLi7z95DovDDoPigZVyIZC4zyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WTumiZkJ;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67964606A689
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 16:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67964606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WTumiZkJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94961b68685so1070307285a.3
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 08:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230656; x=1796835456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fsNrO3b2uSZN+ZjYeOCx5Dwr6PfTi217KEjVpTTZep0=;
        b=WTumiZkJAgkM5Cf9qk5FWo1jKl7PThThU/WHjsWBZRisouey8S3rLmD5SgkBRRlzC3
         gRrqR1Wrf3A5mFqUtJMpTgJHbVzYSh8zLRCcH2M8qRS42sFdsau45Xl9wvGJqqEWUSdA
         MaC1jNU9MCSgJSsRshYGbpABfQwYtQCjGtkEdG2pbtAqagZd2T1IpEHXmKFo2S5WefOZ
         tijxZ3WsShMT3sjiXlvggAh4sxnDOhlnfOj7Q9p0jkMFCBudSBfItskXOUTJQqw7GgKm
         Knu6G+++O2Lw6hNa9nb2KjYw2S0mi75V9AeJYu1nMOVoEPLKffRgS3OPf4DTut6wvKRI
         IAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230656; x=1796835456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fsNrO3b2uSZN+ZjYeOCx5Dwr6PfTi217KEjVpTTZep0=;
        b=n1ikWmvXYaaxqzM/NOV5fZ/GM7waZw2oR+ohejdh/4Ozw10Xw3QH3fZ5Ur95+Dc4KP
         PD9VgrT/ActJsgRyyKIdACUVa4zJoYgsi5J95sVghf9azkPX0i3c92k5S4ZvaWR+ondz
         MeWjiCs+PMSGdd7ZqMKaASfjbz1mR3exXDubKanRQwPsQAuMe1zdp0jiVKGwU6A267Vz
         FKgEyYkDJErJ/5YvdmRZ7h0KfZ/MbVBrplDTaXlYiEsp+EHlxBqKBLot7Db5/QX55FeC
         mMhwfGRzwPC2ufoPtd/B4rCISpurXAXUl0uKmOPZ897kFNmDzZkVRkp7DvO1volcwgSH
         H7oQ==
X-Forwarded-Encrypted: i=1; AL+hErF1n5S2ncO+vMlJ5xRlw9Q247GPm4kJsVdy0LPESOg085N6reZKj5iiW+bz52uKtc6o7z9tkve4/yI1@vger.kernel.org
X-Gm-Message-State: APuU4Z+3FZ0QxwAsk6CRkTGJ4VhLUCgZ+pENrhJfSgrWHY8qll77DRX4
	AHslqmieLkMpbEq3aOEsF7DklBrrcV6hPLQcCFrF8Wn0Tauy9qf+iLYjT3hjGV6MT8o=
X-Gm-Gg: AZFdTZfx2Ro6BTNBfSgBvDn7ZPIhmyY1bL7Sv3zmIY2MNRB7QBszuZCz6qwGh00ynAS
	QJH4EzwapkygWcePHUozACzShkatKgYboCJcwk7kmIOk/81DYYmZYNuir4fF6vllGqNm3EvJw52
	hWRmZ6tDLjsyh0HUtR11Hky2UtDOiQ3GL7HpsBhWvGQNRoQRHM8sgCa1kHwZPtIRAJMBsck06D5
	VRiVZHnErLet8GYkr9dLCK5rYCkwZgILQIBi7fYbgoQE/lLTAxQfr6ltKuY7ffSPD/qeBAPHo6v
	+QzzIoI/Laj6wVqvoglqPMtYjTd7fkhXeAcb4sfgauvoXC/oOhCTh+vDhwfmgPni/W8yQxXaQk+
	aZa8fjMehaRLYuf0kAKw9BsXgg+juxjKo7HzpGAyKU0uFXncVticd+TdAVmvJKkifo+OzM+Nu8Y
	ZO1zki3mHpP2GfYJtwt+UcaXgWlrI8Wkip+Un1m8gRUW9dmENEj/zlWmjn4gHGf6lXx3VZtkj67
	NpS/7mZHpESZCLjiKwxII0XaD5u7P88zy1TF+PMDubxiTlwk7ypCvud9j1zgvul3fMU2GXl21vm
	Gv5G8/IVh6DxIPIn3qi0583cLod2QLLfQdIpiS+2RFwToQ6jbUjPyYwMTl/mlznHyAiarPivUD/
	7OaTLLmB5ydog35IE+1kRGg==
X-Received: by 2002:a05:620a:2681:b0:943:faab:aabd with SMTP id af79cd13be357-949bab3e45bmr6831978185a.52.1796230656321;
        Wed, 02 Dec 2026 08:57:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3127063085a.36.2026.12.02.08.57.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:57:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Wed,  2 Dec 2026 11:57:33 -0500
Message-ID: <20261202165734.51018-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202165734.51018-1-bugs@stellman-greene.com>
References: <20261202165734.51018-1-bugs@stellman-greene.com>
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

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: no code change.
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on 7.4-rc5 with this series (arm64 QEMU/HVF, KASAN, ERL=1, no
CHAP): wrapping Data and R2T SNACKs got a Reject (reason 0x09) and a
following NOP-Out was answered; valid ones were retransmitted.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5, Claude Sonnet 5.5 and Claude Haiku 5.5; the fix was drafted with
OpenAI GPT-6 (Codex).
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

