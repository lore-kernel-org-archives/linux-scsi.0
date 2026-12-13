Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129258;
	b=M85TR02F3QRotbZtdXpZCRmNKjb12xQBwcXe4X6fdXVsXb2lKpKnaO6jnPX6y9s0oZKw
	 S1SxZ3gvGg4IPdtFj02pGP/LZXKbQsJP+27zew0GRRRbW4TNXIjAMkMVeRwuDWeUpL8kd
	 N8oKrUAkp9ZBNk7MXjrjLVPA8aii6jaOtcW8/xYhnQ3QEJBphS+B6qEzl5cRCTgylyNuI
	 HF7BuWq+QZuqm3wsiaMWnhxg569A7PpMhKoAGIxWZ80p5OFHMRjKj2GEzVPfwWb7KzAda
	 xVfXF5bRqKd99DYOOaKJYm17GjhrNo18ThEXTTaTPSEJCqXyUgchUavcU4/FtCXoN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
	b=KIE3hl8RMsRbiRh9KvV0JoCRSe6uglFrK8MsRK7oRm9oRbHNLuW1ADeADJ66FVVBsLxu
	 c4NqeVra8VzIa/qLZeMxphis94vbXsnAYlyLA3/EVLfsKrnnotmHmLW916qPf9ExJ8a4d
	 8lwgEwTGxsSGSnEwQR12Y4n7TFS/81NbFrR75fm8I8iLwd2cqcvpCeMtyMjnmXi02iA0q
	 6F/KdfriYRczcpHwKK3/V3oTVvUtX5XskqwDvKThz+93EKitP5Ayf93J8VFwb2I682UUx
	 yqMFssXocMPdg/fp3j734ytat45pG66bVDjWZ0IFI3jP6Yd63xqBi+KjlR8BRjNNvGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TxmoyCWF;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EBF606A32F
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 02:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EBF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TxmoyCWF
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e6cf94434so25722911cf.3
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 18:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797129257; x=1797734057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
        b=TxmoyCWFbaBQYluKYv8g3iOKYsrr4yfB4K9natWTPXw0s1FLEKVMHanj/2vj6HGX2Q
         1XKCYrqaI9qhDg83x2KA/Q5+UrtyI5gUsBHQJ4OZLs2Slt/8y6XQpFUuaaVoBusIn1az
         Dx0as9hbi2/X6OcEKXthNjwcDqkxT8fod2CR7BUb93ZA3mnYGPz5/Hqeq54vWFnf01Vq
         Gbeklfg/TPRY3UdcnKnTEMF/lEzIIqr6Wov1tzENDMoF/MvHXKkvh8C5QcA+oSfwkoQN
         4E//7Q5NXTrcnckvcX8gPgH7PfAd9tjJJsUQ9EN5lOJ+CJ1G4nffw/hWzlo7cPrfccbc
         Hheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129257; x=1797734057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOGhdsRka6bPXlvqcSgSBXRiNUgpKH7dFbPLW3bFvJA=;
        b=VN3Vh6LNN0WAaPjgx6gKT3yIriOHlqAU9GsTlRYWtFSh0c00v5M1pSKIsw+2qDpPF1
         SlcLSg9fP1AhORAdlWhI24RlY0nnTc+nw+gNVK4b2H/hF/9BCBBfbsTHnhoN5QdwQILg
         aBSB1CcKIJxURyXqIiH2bGf1t2KAOWp0ebmyZlK9OBpzfInckPV4MCAgLnsV/YIoesk7
         0CahqQ09DIfUpz73uIsUV7RKfCd9qtQ/Cu3Q1DArjBSyIJrukKH2nDZmQsI71M3A/kqS
         gq2kSIMqHS7DBrpdIBPCugJmShcU1ti9lWJh6zbo0K1MAL++MWF/tXu63TNqhKcM51ay
         NlIA==
X-Forwarded-Encrypted: i=1; AL+hErG7F6/fk9/7fgsK5lde7gvGvknbczklFgcxCo5fCpv/f3hJ02Iy1y0Al64XRoruKsrsHIcc4/q8JkML@vger.kernel.org
X-Gm-Message-State: APuU4Z/tWnJ8fwTdLCALunyan/hE36W74gftFLyueRlO62eDExaIwwto
	8a5m8Ye2jbc3Fur4tpM8sJmNLD9TzKKJ+BmiNuMKL5qoHFVn0NC2SkY6+5R1NNzSzsipOEo8DjW
	6ZuC2vME=
X-Gm-Gg: AZFdTZdRHRPOlBqlEBTv2zpTFiG9gyJ72/lh82hpBWi/mnGlVsyk1f6jr6Q9LIukgs6
	sIuH5zJ7ctP0rkalxIdWXd/5mZ2xN8a8BDsIOJDPGfVpu7TWDqAoa+DriVIOTeNqZs3j8Nnr+TP
	m7b7TGh56hgmZQ+qpCmUMyBtQ89PSO479i2Ch6mmUq8YOXy9bWHRGvZHcntA2+vrOnnWB7PJVZC
	6kRCcdFBDc+f9AR7fchH7HERHAYsS0xpgbUyCps1UHAA8vz9IRowX/3MYVEwKS3TuQJR8/qfb9O
	aHufyInzOYpOMvnSDfqkTgPCJxcunKFKdmytFCy//3gaiYrqYTCFekdqIbFeqMELoc1CzGzVTFg
	Fj10e5Fi587zYEq9aqxst/dJcpPuPbjXY9MNkk43JTn+w+r9mMjs9xcPlWKf93vHm5ymg1sQqm9
	87890Vymeqvr65RcHpIgrh7vj1MzUf1YCtuqUXR9xSeoyy+J9ZAZPVVX1CJuH4ylg9rHY9BXPLv
	Hx2FUkORHbROdnXMeoWX2++/evvto92XUBeGjOOY4V09eAeRqnqlXneEeHcRNlL+HGM4jN0tPQ0
	9nq+gQyyiQs/fyV+UKrpKPzjrjC+L90QU3TDAkrMd5c7DyG1x1rMrElELYzgtj8m1dzVAJAnNXS
	FeQ==
X-Received: by 2002:ac8:5a4b:0:b0:55e:ee19:b2b8 with SMTP id d75a77b69052e-55eee19b5f6mr15288251cf.26.1797129256968;
        Sat, 12 Dec 2026 18:34:16 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd28d1fsm4684791cf.9.2026.12.12.18.34.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 18:34:16 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7.5/scsi-staging] scsi: target: core: Reject SPEC_I_PT REGISTER of a registered nexus
Date: Sat, 12 Dec 2026 21:34:15 -0500
Message-ID: <20261213023415.86861-1-bugs@stellman-greene.com>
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

core_scsi3_decode_spec_i_port() skips a TransportID if its I_T nexus is
already registered, so PR OUT REGISTER with SPEC_I_PT succeeds and
registers the requesting nexus. T10 proposal 08-025r4 requires the
command to fail with CHECK CONDITION (ILLEGAL REQUEST, INVALID FIELD IN
PARAMETER LIST) in this case. Return TCM_INVALID_PARAMETER_LIST instead
of skipping the TransportID. The status of that command changes from
GOOD to CHECK CONDITION.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on 368c8aaaef5e in arm64 QEMU with KASAN: the REGISTER returned
GOOD and added a key before the fix, CHECK CONDITION and no key after.
A reproducer is available on request.

 drivers/target/target_core_pr.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a32876610..996397482aad 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1731,7 +1731,7 @@ core_scsi3_decode_spec_i_port(
 			dest_node_acl->initiatorname, dest_se_deve->mapped_lun);
 
 		/*
-		 * Skip any TransportIDs that already have a registration for
+		 * Reject any TransportIDs that already have a registration for
 		 * this target port.
 		 */
 		pr_reg_e = __core_scsi3_locate_pr_reg(dev, dest_node_acl,
@@ -1741,10 +1741,8 @@ core_scsi3_decode_spec_i_port(
 			core_scsi3_lunacl_undepend_item(dest_se_deve);
 			core_scsi3_nodeacl_undepend_item(dest_node_acl);
 			core_scsi3_tpg_undepend_item(dest_tpg);
-			ptr += tid_len;
-			tpdl -= tid_len;
-			tid_len = 0;
-			continue;
+			ret = TCM_INVALID_PARAMETER_LIST;
+			goto out_unmap;
 		}
 		/*
 		 * Allocate a struct pr_transport_id_holder and setup
-- 
2.53.0

