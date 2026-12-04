Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363262;
	b=eFTGqadqUL+u50ylkXK1xjhYicjrNT6TvP77RPLXKNUbR2HvfgUTd6go4ffBbNbLvuvM
	 nju7OcqYFAnr7FvDprEL680xlXfjraH5bJ5LSSs86xxUND8ahvuLSPwMgwb/iZuEubyZA
	 KjoHFvwPvvSfnElDZLyNXs9/O2veZT94vtDV8J5JEOYt6lCO0mdUmrnKcSQWvB5nT6Ttm
	 W6xJU8qQ4LtM6Wh6xeGS5FJpR42o4mmMTEmbEaZdaXcRntzN+7xuatl+YKvo1Rfym27l8
	 fqQ5tbOohfL8O7q2I5c1u+erbUV1Vtibbubp6Rz37vZQBIzg2pQ1PKl6uy7cVSgtqGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k11S+THrDokEnD9VwsGCDh8MiSr7zwU36VQXICNYyJg=;
	b=J5Hqadbd2GM1+iUOEGbkJKgj5xfBYiRhwXzOpS39RJAkeZrVE1f9aXePv9NOAuDvkd3q
	 ogpWSnHiO7ohSzZKXBM0xKTh+a+2yNcf9RVEJAEvw+5ZwriGVUlkG8z5pRxT2eInRo5Cn
	 4GM+7g/yX0WpgzXtnBrcjYsUH5nb6b5nqXnBseGZqdHddkbKqTN8JsNuUBGtUKuCGnWFT
	 NVskKDSz9oycr7J/CS/qYpPrjxcr4qD2vA6kJ/LIBAcKwDbZj+sz0GBGTc5rNj1B7XOxF
	 eB/JBHZBv9EoI5OAJING1gpKV8rQzpnrC7jLRxfxp41RAdWywh6H9OfNEXuliCDrDBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hAbO5N8S;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA20606A32C
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA20606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hAbO5N8S
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5569551d19dso16736861cf.0
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363260; x=1796968060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k11S+THrDokEnD9VwsGCDh8MiSr7zwU36VQXICNYyJg=;
        b=hAbO5N8SYM3eDxP2IIQMBUYxaAxZQflVx42IihmReHYfwZL02CJ47t2wlmKa5b0vkM
         lnoixv2p2fz2dlpFSC8OSFoqhuV1VwBWo9uKDs77AdxIqHndd1j2Jitkf6sXBsM4FGvo
         s+tCarGRZOQNYSmN59RLJw6QmOVFNtj4+EmkWqtqAeibs+lyDfE43saSs2GsXMTcYacy
         XGpmt0+j/xZryCo7rYyVz/KhcgNoi5ZxB0VmJshZfaYQGbkm3cfpKg7XPkGwr1MkOGxZ
         Nv4sVUwHxG1WqK4YtW3kJhmogMimPtEOJ5f/54xjgvCy+FgCAAPzhEAVDhItrerigatZ
         hsrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363260; x=1796968060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k11S+THrDokEnD9VwsGCDh8MiSr7zwU36VQXICNYyJg=;
        b=dA+QT1pGrZu3KKWbr/VfQaSgZtuC62VU3g0Wcs6niKOUTaeddxkZnxteFHZQi1KAVo
         Bcv6DJOYArY70sKKz2ZJwyA5rhyvHNSZohV8PmJ6M3hO8fxoPTmF5kwQ1Vp0roTrnh0N
         1aiZvaMn4W9I6SHjoIJ3IOwKhW5O40ED0QEM6B+SKiHYs56svOy1582CxyfKnU5ZR6oP
         sjO++bPJLwTORtUrBEmBK472IUeC4ga9sb5tJER9QJSVwygWxkWU920ixQxJxkBqkTCF
         V3er8VryNjJcPmI6NLvJK35A6PUUPeAjnmRr7dtpJeXpLBzE48VaQQRfv7rfEF8PklL9
         Vadw==
X-Forwarded-Encrypted: i=1; AL+hErFOBfYNGI+vh0QvAY+g8REMC57+s1AiJ1wpR14pP4tgXrU5QaOG+7SmnaEk1EtRL2y/Y40BCLSZ9db4@vger.kernel.org
X-Gm-Message-State: APuU4Z/hfCpYCkP8rNhaN5YnO+Mr4GJhJlVHQonxxe7aMLS6X0UUhy5v
	dnElBDfYadkX6XBhiikrA9GtYZ7JVpYt54sAHBqE6Q18GDHFJyjRzsUeipmqHKxT/70=
X-Gm-Gg: AZFdTZdKtnG/Jjh9JyozR090ekcPAl2Ccszj0xYQwHQpDBJEMuLxcaECiz4BmEc+n4n
	45kAoXQDMw9IG8Q+HRRjKgxxazKk8AnElCYuOo87krG0/bIH5UPKl0aDpQKpIPuruWwVwJuvCSw
	ij/N3VHJBMffo28yTn+iRwtyKI+3hPbDjXnHJl2eqDSO+GC28MHvSaEr+pwZZIVxJI8bj2esKrE
	Z9Cxp32ocSL3ruvFF+qvRwIeNHEoJLpr1Y5ILvHy4AGYb7kEcMBfkLuuGE887suA4Qhtg38PVA8
	VDZcWCm/o8isZRF5aP1/bm+gqk0mgekH5UJmeYtl4lw635qPMMebP7e9xaUkszLO2nbYdBIDRea
	L9AkDdW/n0dV2HMbI8k2nISU/qKvDbTFu+PWHmQ/AYvqUPsoFuEPgFMlN1+GCI8AMEB7geHQRPb
	0x673dGwYv46FX8tH9XBL+BYc2/Uo9W0yxg33F7uQcKMapsXz61K0/HDFZ7vUCqW+ANV5bVoXWu
	YZBCTN/+wUefkJ5jgTrkW8CQUD8YLFH3lV57zqbqNvmk4JgMSkPwEGzB4Aq9x/84nw7B44+iyWL
	q14xOqpp3+49o4bHZgfZZFlh7ui0be63frf5G0wI54EIxmNqsSYvu8jcP2PhLjcU+6JvjsTBiFg
	=
X-Received: by 2002:a05:622a:2592:b0:55a:eed5:7ba1 with SMTP id d75a77b69052e-55e3897619dmr12689731cf.17.1796363260479;
        Thu, 03 Dec 2026 21:47:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm12414581cf.20.2026.12.03.21.47.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 1/2] scsi: target: iscsi: Fix leak of a Text command rejected for invalid SendTargets
Date: Fri,  4 Dec 2026 00:47:34 -0500
Message-ID: <20261204054735.45435-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054735.45435-1-bugs@stellman-greene.com>
References: <20261204054735.45435-1-bugs@stellman-greene.com>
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

iscsit_process_text_cmd() rejects an invalid SendTargets value with
iscsit_reject_cmd(), which doesn't add the new Text command to the
connection's command list, so the command and its Reject header leak:
ten immediate SendTargets=Bogus requests left 20 unreferenced objects
in kmemleak.

Use iscsit_add_reject_cmd() for a new command (TTT 0xffffffff), so it's
listed and freed.

The leak was found by the Sashiko review of v1:
https://sashiko.dev/#/patchset/20261130063456.58615-1-bugs@stellman-greene.com?part=1
The fix and this changelog were drafted with OpenAI GPT-6 (Codex),
Claude Opus 5.5 and Claude Sonnet 5.5 and reviewed by me.

Fixes: 9864ca9d27f7 ("iscsi-target: Move sendtargets parsing into iscsit_process_text_cmd")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN and
kmemleak: after ten immediate SendTargets=Bogus requests, the second
scan found 20 objects without this patch and none with it.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c13..7bf4a3b0998f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2226,6 +2226,9 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	return iscsit_execute_cmd(cmd, 0);
 
 reject:
+	if (hdr->ttt == cpu_to_be32(0xffffffff))
+		return iscsit_add_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
+					     (unsigned char *)hdr);
 	return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
 				 (unsigned char *)hdr);
 }
-- 
2.53.0

