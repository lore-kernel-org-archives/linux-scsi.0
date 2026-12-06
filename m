Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574763;
	b=i9YrqHak99CGAgptQ2hctVHtzoATYq+eFivT8ED/Fc3BTihgZp/49//XQ4T9O5Xy3rmc
	 TY/pJILzw1ikMXkDpZCDqt/O2obqVU96OUEZdAplXnDUHjUMmNFoaW6jtExyCyuHgdtGa
	 oUqy633ADotUV8bDtW9qGF9exIGmUuKH5Xh6uJqwQpMQQvg68c8J2Z6OQyu3Ew3cgsqg6
	 /I5pPDX/vnlUEO4OyXZ+s8HRSv/KymkV8u4cnHYQ/FlJdzZ51/RhUTNpXOdEe/ygktFB2
	 97s5bY0Fhr3usD7DXSNBGfiuWGJEWnVrjUHsITPOcL/Cli2Q9oZZT1eRv76zB/xyBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0WpNUBeyXp17qKYL4BrXKc7bW2ZUUsZAOuH6Ws5Q/8=;
	b=q+JfHJl4FUgXUsA8wQeYr94jtd2HtrJ1/EVPQAGnWOaCGsEwtvMzvlHW4PkOZTfvPwwK
	 MYV4Ev8e7vgI8LMtoKa9xo/DVKuAD9vWFwyTaqvz2iLsC+D+9RVtOQiMVpUhJu8JXFJ6g
	 Iwye1svzpDoOPIu7uQzdyk6Z5vkSwa/juHX512F8L55jh9zptu+HPJrIEyjxHOnW9qyiB
	 PXbj5/Sw9wcUVLpu8kjG/la0F2u/pCR4O/Ogkg/sX/4LCIXswX5ffg3816TppdYYfrDkp
	 +sQPmJ3nUSnikUgBrOLtJQ9S3wFZQgtSEHEp6AaMOt/Xkr5mtDJFnz63R1rPyq+ZBGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="QSLNT/h4";
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3AA606A333
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 16:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A3AA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QSLNT/h4
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92110499585so24596056d6.0
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 08:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796574762; x=1797179562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0WpNUBeyXp17qKYL4BrXKc7bW2ZUUsZAOuH6Ws5Q/8=;
        b=QSLNT/h4H1Yiz/YE3ilbNnm4M8k8HVQ1XXoFWIJVHAK+AWFGDrqvQXQaFZObLd6Sl7
         k7PDwyIl0gNm+dbXkSI6Ns1Wfb64+oeGWAYBwWq3YUOnH7e0P9ISNvGs0vny1oW+Nh4L
         Op3Zcmx9BnjkYoNbX4S9OajMUGgtTyRCvjf+XwUUQbtCfSzGAu6oPK+YZuwRK0bA7XnU
         GYnzRWIec+4WKiAPuMjnGBWtxZ02kc4arzvgusPZjyWgM8E1oxxAitCldrm5AzLmkvL2
         JhZpiyrWgjhW7JsLEmKrYewMT3ktVAJiQ2Byl6+nWTpQQ6cXiY9vUFJhpo5TZW1nafA5
         xTvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574762; x=1797179562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0WpNUBeyXp17qKYL4BrXKc7bW2ZUUsZAOuH6Ws5Q/8=;
        b=T0dh+R4TfPZsqOjBpVsj+XLua0Smf7qbmp87J/s4KXvX9zoNhfUoh+joXdorFvHnHg
         LjZIAFhq/cgmYY0VmukzzxljeHssx3GHuKhkE58TbxwGy7hi+akJD1ezLGj/BE64R1pc
         e0tQrUW5yC5yIKUkCfZEPKsKmIz2EUnIjWWaB7m4KPp0QMDWogKIJVwslYPOScRL9TOB
         a0NRgG3JMMsulcjp3JWsYaP3oL8ScFdqbA8jlNiw/FRLaI/Yr8im+4XvgSYh/4E0Nl8u
         0joid4jx/cHYl2CHPMxnHi3Bm6iIFf8llWaSQFgJT5A44H0L7D12YTGbUq67SYtTlgSM
         sfoQ==
X-Forwarded-Encrypted: i=1; AL+hErGm0S1uK75IaEhBm9cLv7Q4bbmzAlD9UIQIeaDLG4xNSikRNxYkY4+nG04RPK+n0LBaOdln6P2aPbcB@vger.kernel.org
X-Gm-Message-State: AB4q+uGmv8/DAx++ghsKQt6hxAuUz+RBdpUxLkr7vEfIZDZakzuJoN6S
	cKqJQPtNzQuWTytwvp6zDBmgF0Oo750zpUwRxZs5k6gKouBl37nG1CmxsIViKknKtm3o78NggPu
	1trOUlss=
X-Gm-Gg: AZFdTZe0WH0X4p3H6HJqZg5mCMCD1mUA7RHnP5aLmF6IQf0i5lNA04axgTePY8RXCBm
	R2obfZmNhTpBV8cg7SFNrV+UMRL+EqPrE/rj9ZJAr8HEWP1Ho00OYeWScbw9j21fU0Ttw8WmLMx
	sYXlrzb6m1Al1fNtbe3YMzwohdG6G/jGpxM7LQFDLfOvaQoI4+3yaKlPYgvMVNbUbGZhj1JYR7x
	jqPnqMNUdm7x42/21nmtknXuBm48N+v0MF1hcMw83/FRjCKWm4waD20p/pYQSLp2doY41OCbwKv
	hizFyDCwfuPCHgkBsR1FurJWU4oSDvYRJO9Y8IRKOwZ3daoWFuHBnzh7KAoV3G+lPe06Kd0u2zT
	doLKIdC1ISrLJbE4bRMW5B5PbsJPT2QcoAiTD7v+KIm+J9O5E1o5HOtxADdywNSngvTd0kCZ8+x
	msZTiAnQzfKjI440rFSAbG4NSR9FzQAW+5Xo9e3hG9V1Z2DgnQVS16uKC+HkeoHN7xK+U1IO2IH
	g716wqEnfi3vdETGR2jl3IiKIxCSnjuccDqL55jfPe1gRi4dJiIX1XdoBAY3ZK4NBr+rjCVLtId
	HxaHz5wK4a0VIcdO4RUv3KtezOE+azawiOZ4AVcV1PdP8YTl6C7KduqcrHCFxqBvni2SjeMXtWP
	W8A==
X-Received: by 2002:a05:6214:29c6:b0:921:db61:ffc4 with SMTP id 6a1803df08f44-921e24643abmr128713106d6.22.1796574762261;
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a0a9:e75f:a076:a29c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm70843306d6.18.2026.12.06.08.32.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 08:32:42 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v5 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Sun,  6 Dec 2026 11:32:38 -0500
Message-ID: <20261206163240.88044-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206163240.88044-1-bugs@stellman-greene.com>
References: <20261206163240.88044-1-bugs@stellman-greene.com>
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
BegRun + RunLength wraps in u32, letting a huge range pass the check
against the last DataSN or R2TSN sent. Check the sum in u64 and close
the connection on an invalid range.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: https://lore.kernel.org/r/20261204184320.71059-3-bugs@stellman-greene.com
v3: https://lore.kernel.org/r/20261204054748.45560-3-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-3-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN and ERL=1: before this change a wrapping Data SNACK got Data-In
and a wrapping R2T SNACK got no reply; with it, both closed the
connection, the R2T case after a Reject with reason 0x09.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 20eef05400e6..5d59f409b225 100644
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
