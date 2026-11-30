Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020096;
	b=BI+IBONES6AW1bHGIX+l0SNa7KGK7ymuQfJ+7yVje+Vg/JiGeqEtCUeWQFEO07WLZIR4
	 Q81FUdv4q5rYlUjC5Ik4TTO3dWQ1CSFQNJ3u6cUBO05vzdSkRgobB/v1OQxOep/6Wco1n
	 Qn9f8moC7LHRpxJBd54jHN5y+C4Ez2yxB662Hp5zcEWEKWJslUAyNFFfRESk5/H+R4j7w
	 kFsmZJYqSYxiK1pWj0GGTcG13Op13ctukQHlSPKZ2kNM2qlZO5N98riyFzJ7ZlnteiZDD
	 LKuGMf5NgzKR1IgYGWYTSiVqiZScPj5YD18CnW/5TdeGPZllTSmq0tq2ZLRoQ27WJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ark+IOBxFvymK29Ss/qnQgxgfTrMhgqucF6KopFrEPQ=;
	b=5a+npObXWY7Nqa8JmPxGEJDnZjF5j3oOcSQuJXpH5SG8GAFlsJ2g9mCYI0iQzEsKfjXW
	 zvJggRucodzXu3/Je74ZsYYNoQzBBMC7l124SpaMXdti6e/Mf1ZN67sz1LfqZeFlJerve
	 6IQMFUF/N8tjp1mnSesAglmT4GMhFam/sKCETIWqvRsfHcHZqPQDc1CuIcBhJQz3ciq4Y
	 sKBSlJfFyODskqFcwSTjXo6eHIw6lqR22wwFmHViA6Z2tclRtJraNC0U8CzUY3BoC54HM
	 fSOExOaSSx3sGv22WayRp9V9he2N7IOuJleZ035bfsf37r+shMgQhorgWJ18Wiq62pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C6r+si2z;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC92606A336
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 06:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC92606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C6r+si2z
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55d6deecef6so103411361cf.2
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 22:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020095; x=1796624895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ark+IOBxFvymK29Ss/qnQgxgfTrMhgqucF6KopFrEPQ=;
        b=C6r+si2zdgNPH3cpDfkOF8/6aML/JYa65K2rGshLXEhgZsHtw27dZXj6Q/snydEF3c
         Q6Ava9oSe5BcfOq01fSscWXlG1ha7S2tfvgICcE+Ch5SxU0PC4ylOIR8/BYgp6G+wRSY
         wddr315FalD7G6FmjyR5Zlc1JpTgj2cjiQ0XiA8kWeVhvp2X41WrXwp8+ZZNgBUwUWOm
         fGbJaN5j9GaFW43Wl3qGza2h2wHerPwbNKv2MpemF7yAXcW/xvmL0RJ1UgvPvDnecudQ
         ph63nwJNiVmtcYFJ/zKlx/nmyFj31n+vRurGhDKOuDyI7eYXSjc/WU2P7JgGwpw4ps3B
         InzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020095; x=1796624895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ark+IOBxFvymK29Ss/qnQgxgfTrMhgqucF6KopFrEPQ=;
        b=L80121zB7zne5NRXANj/0Nt9KtKbdlivkA3Ob1QWwSXQaHpuOTfGn9rjT51Eigghon
         zRoio1s88Yk8f3H9ETWuCWKSf8O4LGWQIDJCtvzqMZQaCZaJZHIFG6yU9YhlA1PNoEu4
         L56GOB//+gMuZau5m/OYEA2wiC+kwI4afknoAcEtOFs5oRebZIGXwxHxIkqwaQ4Yjruk
         6N55y87G+8IHrLGjzdJchlUFqqBtNJOwkTOiazneZjZ1KnvYb0Nsim3txpMgGgLm5ouW
         tpnYdUatcwu03l6t2WQl7GksV76AnHqy54HrE5BpO9LsP5HyIDQIH7teBl9H9z74it0r
         S12w==
X-Forwarded-Encrypted: i=1; AL+hErHFzSuKe2a0+7mbxjaXrHDhaX45xjDyNQO065eEIpOBHY1i+Es2bQH5PmDn5AWSX0IFcWwtHhFTA4GP@vger.kernel.org
X-Gm-Message-State: APuU4Z9QutDRDwG5F/lKLsRY1AmOARbz7q20iCqcgUXITs6XLizbnyGd
	pS086YbC6JTxCeoew8WuNfU4DtpJRgHVxyYVyqDTQgcAQgoVL47+S8ia3b3SFffbwjI=
X-Gm-Gg: AZFdTZfFby4eE9VntWIpgwYkfMCu+fayB/K3U4jagSUmRE26JJUez3Eu8bSkCHFwPlU
	KsTKK/jwqnPqabw9hULhvYepXtBwxT/Nv3f7s+kJsxtj5QJcgjnDyDTZmC9asBfgmFIErSK86Jx
	17PC3yKMjamjsdF4l5tGTTyPddyJs1Q/TUdsiVpNycz2eXo0SI6UF7tBTggtldRR//cmC/amsDm
	/afw1rFfEaDXl3/X8o2jEmDt1z2Ri1d78b3jelR6RyC4CIfXexiX5jcjFE4Ww42wH31++ROlrGk
	x2vxyC+tVIk3IVvZr67UzJoeh8svXEnElq9IwsvqIsbiWSe7saHVqIb/rpfmGzjLOKM2tS2ND/p
	0bPebBPtLPO+lddXQeVJ11HobiOR6tEatIctW5RT3rytieJlxFbJ+tCwwwGdzthsdhNlEnVvAZ/
	eIquGN9q9RiMVECDKBZpCQnihLW0j8rNszpgqq7aOTrQUgebTVpw4BZ3PEtlk8gKjZPqiRyngry
	hAxrLyO39Fep4WR324uyreTPL7MaDedf5iAZqQEtocEoDyminJAJ1tkF3n2mQkrCInkgLo/NYV4
	sGksZA2wEej1ceHD9xDogMIWYxODJPfG4ocIK8YPMi+W6WKsbu2i26g/NdhF5EEEBzdd7rSCvOp
	XEw==
X-Received: by 2002:a05:622a:2507:b0:55d:3795:f941 with SMTP id d75a77b69052e-55d76a38791mr623836621cf.29.1796020095067;
        Sun, 29 Nov 2026 22:28:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm291336806d6.19.2026.11.29.22.28.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:28:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Mon, 30 Nov 2026 01:28:11 -0500
Message-ID: <20261130062812.56660-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130062812.56660-1-bugs@stellman-greene.com>
References: <20261130062812.56660-1-bugs@stellman-greene.com>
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

iscsit_handle_r2t_snack() and iscsit_handle_recovery_datain() compare
BegRun + RunLength with the last R2TSN or DataSN sent using u32
arithmetic. A sum that wraps passes the check even though the request
runs past the last PDU sent.

Do the addition in u64. This changes behaviour for wrapping requests
only: they now get a Bookmark Invalid Reject.

Tested with the whole series on arm64 QEMU/HVF with generic KASAN,
loopback iSCSI, no CHAP and ERL=1: Data and R2T SNACKs with BegRun 2 and
RunLength 0xffffffff each got a reason 0x09 Reject and then a NOP-In for
a following NOP-Out in 5/5 runs, with no warning, refcount or KASAN
message.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Sonnet 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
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

