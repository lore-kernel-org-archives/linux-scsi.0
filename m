Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983207;
	b=3GYzeyqLQE9KcKj7j2ov98obYQhbmh8AyGEoDJAzV/lX4kxX9/mGvdGpcr12WOkbHT4E
	 +eXEO1ThcpVDLRETikbI6lZrUl2knZWE4Y3hv+xy1CAUeV4oaZrSf7g5g2XAhkgZCDLI1
	 7sUAF4hv5/4jrAOWowFTqheDkxnaDj/qnTdK9n32A8yXBKV2G1tQm3bj1jNzxTjgYqxyW
	 eVdWrra+DSJBwbBjvwLS0xgZByLB70Iy61UnieMQl9GsywOjrQQ6vEGDt+ilBYZrnYx5l
	 Q9mA5BzK2k27c/rYLBYhGK1fjYoBIvbHeP2/OOc2K+t7lsY8ewTH0tu2ZmTwsGGpJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
	b=EfkHPvsfsNV03VoNOsG5BBqrL9hEqueIdkgBQANP1AOf/g1BltnLNslbTR6r5u5GMTxD
	 P3q5/Nh9mPXOpth9IkJD/AIQYk5fZPHrU8Xt0MFfyZiTC8GZfLRwOKYNBsiQ+HVUPQJb0
	 cBkGoQy5OYRvyzdxkBouMHsjNRpUOCQyNSaZH2ao0ijS3egLY7eALI8D1Cf4zdNGNzD0K
	 pCV+UyOUCRACIuf8Xcd/N44tfoEMqrziBsAojZ6Jki8A3+Eyquqlm6GZXBeyeTqbSdeOa
	 wtOOn7Vnh/E2dp3+41lcwNv3Asjb/qhk4eUjBlXwJNoJoAFyZjeWBQ4d7ITS/vuvA5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFB9606A337
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFB9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drr1FQht
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3026351eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983206; x=1798588006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=drr1FQht2g1AG1MrdYTO4wrN9u4RnTkMkavMn1dMzyygn9gPj/AhHQgc7AbKKPXZCN
         6AyYq0jaN2AG+UHqLhE9BwnvdFpqIlhsd5ssKbAM5KGPKZCnoaswQcAHivq0ORd56RTx
         PnCdObZGMlqzovSfNS6IYv5QdbvKWoGWkuStbKaWO5E0Sk1mQybclRv0zmcc8b0x4auu
         ZrDNsr1C8U6TKv7yBJW6XqWPeKj21I/BuVVMJE7ZNBlse/NLB654zURjiIfvg+J8XM7F
         Aq93Fsd67oRj9okjRRcCrvamozWZ94zlhkBE1gM2BJEPADr5EdM7vGQmPby15PCZlWac
         /fgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983206; x=1798588006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTkTZVyi1RFfnqTEQPkl7oDi5RaA7Lt7ORZYlw3fDGw=;
        b=b/7IONXomendH/CcPoPBenCfvGhs0NabFaMPtWUhwfbgUKTQuhQgNddlLtax225t1A
         kX25q0rIwBlgZokzYK+n++gnk6HSvL68qVm3zlUrfLVMqd3IzLZsANGCuS9ypE0P+rD4
         Dmaa+H9RKbR4JPEifdA6nAJ276eNBgLldyyvW7AbF0d4ivrpxKM0Rh8JnFQ4qp0t+ykF
         6VeolxD/sdXkdl0T4UoYfXdkQ8np49RnUVHFqdQAJHqaPZGcKHWbU/EX+KUxac7Yg97G
         K/G1gSL5nLlpoZ4RHZF6kUXdrWVA5IkEkOc/0DPD9+DVaNJqxGig1iu1r459S5vVUxFS
         O8Bg==
X-Forwarded-Encrypted: i=1; AL+hErGE9preaTtvS3dwwFsbwU6YF+TUr7HmgrcaRw005ExcOHkmwjY/4ykQXlU9Q74HIamv0O05QhDDO9aF@vger.kernel.org
X-Gm-Message-State: AB4q+uFoG3cPA+P14OFoQmV71C7ZVlZ6S+1iM9ZyP3JGcA+PwMnaQqzt
	f2H9NInrak7lmq3ITDAxk96irHkuThNkaOrKpmuJxbFv8QhM896Oe84C
X-Gm-Gg: AZFdTZcwrgMoQC7O6u+aoO44EnINjcOBUZbbtgpX2wi3Z4gNy8hzz/TogpfZIGJCMpG
	ep5GLg/ctb9hzAfQqLIHELhkQ5ShsqcDBUgu9XQx4DfRDeqZ26MkriAez9DNoNKvc6OOc+Tyd+g
	R9SDHOR3ZV/3wPlwOldQq+rjT3jQux7FI3HkGZFc0pDNJ5mMYZUGYnF2X2t3plYricGykdH1PPF
	hLYRCPiMibqoov6lVQTVLGPRcAllWae9zLzzceWub6mbpv0y5fHAAZajCFdAqjcHEAjXw6Kv4Ai
	Wbc3jnc3b55oJLILheMmhnQQQaS/NfmlUendPNB4P5HX3v7jKKgIRNwzBnlp4eT2EItngK8bozA
	nBApzm5XMh+vpnV7pmy7SOLQLvkYLIp48e/X6DUcnKpXk3zM8BhnREj1/ctNdVacfBoz9uUi1R4
	9HYQIoxKZFtEyw1RLKCt+R7/dVrVOYRI01d1SjGRzhIhV6rTWKn1jtexpsIK6SVE/RPw09XDfnP
	Ht89SeCrYw5Lop+KYOqoocj24+bmwbK79tqR9fHrUnjmIl8qrmVxFtRUSIvz7cJd1JW4+HZHp8A
	+JTyBepxDOZkisBsHA+JH1EL2AFjoiEI0OFXLkRSDTVRhwiIM6F7I8sVBPkGX1nBJpgVnuW4JoA
	J0LDMpYvfYFapdESjvw==
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr3540794eec.20.1797983206068;
        Tue, 22 Dec 2026 15:46:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm11322573eec.15.2026.12.22.15.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:45 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/3] scsi: target: core: Release ALL_TG_PT registrations on SPEC_I_PT failure
Date: Tue, 22 Dec 2026 20:44:55 -0300
Message-ID: <71411351-4cc8-4a07-ba79-6e41575c569f@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a SPEC_I_PT REGISTER with ALL_TG_PT=1, the registration of the I_T
nexus that received the command comes back from
__core_scsi3_alloc_registration() with a list of registrations for the
other target ports of the same initiator. Each of those holds a pr_kref
on its se_dev_entry and, for an explicit mapped LUN, a configfs
dependency on its se_lun_acl.

If core_scsi3_lunacl_depend_item() then fails for the receiving I_T
nexus, core_scsi3_decode_spec_i_port() drops the pr_kref of the main
registration and frees it, but leaks the registrations on its
pr_reg_atp_list together with their references. The mapped LUNs of the
initiator on the other ports can then no longer be removed: rmdir of
the lun_acl fails with -EBUSY, and target_core_mod cannot be unloaded.

Release the ALL_TG_PT registrations the same way as the error path at
the end of the function does.

Fixes: f32ba612ef0f ("scsi: target: Fix crash during SPEC_I_PT handling")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 1b2d100c7c..40b919e78e 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1556,6 +1556,13 @@ core_scsi3_decode_spec_i_port(
 
 	if (core_scsi3_lunacl_depend_item(local_pr_reg->pr_reg_deve)) {
 		kfree(tidh_new);
+		list_for_each_entry_safe(pr_reg_tmp, pr_reg_tmp_safe,
+					 &local_pr_reg->pr_reg_atp_list,
+					 pr_reg_atp_mem_list) {
+			list_del(&pr_reg_tmp->pr_reg_atp_mem_list);
+			core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
+			kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
+		}
 		kref_put(&local_pr_reg->pr_reg_deve->pr_kref,
 			 target_pr_kref_release);
 		kmem_cache_free(t10_pr_reg_cache, local_pr_reg);
-- 
2.55.0

