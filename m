Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795907847;
	b=0eFcDw2ER1dbw05bdz99vpHLkvXwlYSxKiDkA37S/bCJ8fD5LBs2IzZ9/n8a08RFNJ4y
	 Xkyn/qZM1qoXE+pxNckV1slj96hWIBWnPAd7Z8kjblftZ3OxwWg8FYedfT6PbXf8ZNbv0
	 hQSCVWxnA5shVCnjzY5EWTOvEm7vaQPJJtZgRyWhMLQ0so2nZTpDcK1f/+iC00+jaPFKQ
	 TJ6Kdm0R47W1wJZ2SesPIx4+ogY+rLpkz6ZnBzfdBlYgn3aGQKN2NN7VMCRSgbal7Qamb
	 hQcX/XM54hivX3Jlx5FghGchBcdqMEwultr7yy9hkwy7DmQQbthrEh3nIP+58Bjm6/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907847;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WtdnBLOSyX/eALZ3Gtb8HlMkmfuk7wmFouLYii9LPe0=;
	b=tHc/Z0Fqns6xCN1Ad/LZZHKjDP6JwHU8C6xz45YYhYWRqWedrBwBI0g0FLlGZ+DVZcqH
	 KGDLDSlkbMmvo8HOcEnX2ytg1iGbZg2U63RW4pGOInI4Yx+b0LcKrAjjVl8cSmJl21ZPu
	 xqvYVPPyxOGkc1Pm8E49EKZduywn/EWF3k0vozIJP/0pyFAqcdIQfPojzKUD8PNvL7aPu
	 LiZ4KWDkUa+JLgddIRHylQBZ1sN6Fa7ZrqfCA7RdWw5inaZ1wNAE2oRqac/p5tzlRZw8b
	 hnOuKlDwgFfQOakFhvtsBcbkquj5RDWckVh9TNCPL2QZESCUkfaipGQ+va5zqAKCmFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lElfm1u4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C817606A31C;
	Sat, 28 Nov 2026 23:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lElfm1u4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795907846;
	b=NRlZE1GMmbFe12y9sWgO4FElVVpuYO+52Y3AIQLsixwiWSWjSHDTJJI157BBIZUTs5JN
	 DEQke4G9Md01rNnsEf0/vpbBLM66QyJRzl4oYpnhcexvG6NUSftt1doaI4BbWKr4lTBYK
	 gqm1woULQwhJOomqeGU+VHChkBqYIecoZ989z/1w5qXjAXCJaeXnJvftti/8H4qXMQIY9
	 w6AL+IOco7dn8sFnRojajCLweTKvh5N414evYF/WgJjhUD2GgabMvbGwEK2+4rZpHYtwF
	 Bn3dM4uUbPITAnczYAKIV3OWlFnmHWU0Lx/nGg7pbNUDMuZGNJ8j/kWDIYQxL0Iwf+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795907846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WtdnBLOSyX/eALZ3Gtb8HlMkmfuk7wmFouLYii9LPe0=;
	b=jNOL50zPp0H+TwLSBhp2l4ku3oT4dwL682mOQDSAF4ku8jmr9OFUOnm73axX4+WOdMJY
	 7uHs/flMD/juzQTnXsC96SH1+0KTu89Ja6igQzKgpdXA1FS0BDyV8yLX3WJT+SqxB4ysc
	 y4XOF2QoeKDHD5oxuKgZhkuC2qa2dL2kx1S1Pci0W8w4DweyaPt78Ow94Smg5yHdXgTc9
	 XQVGFWoHqRnOSMGqFb4nvLlNhv1KsNAK9fLXUVQGyczn1SGhPNEJblbAdf0nY7EfYOAkW
	 7tJRAtUYiRoYwSQwk2ISr3LZbnYBeQpHqF2S6qvFMdS2iwhlo6MJAZdDMkmkikTetFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 339BC1F000C1;
	Sat, 28 Nov 2026 23:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795907846;
	bh=WtdnBLOSyX/eALZ3Gtb8HlMkmfuk7wmFouLYii9LPe0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lElfm1u4ZW1BShwDmjH0CWwaCnFHCQTyE3vGY4/ryXRflxj3gJZaVZwvNuRoDOZ6P
	 N2HuShahNw75fHh8ygKikibgdMpDVh7K3ZZbMuBeIkR7kG7/O8luUz/N4viE31d+By
	 BR3MmlDws4TZLL/nxbyEZexe01+iIep0AeMv1CpSPBju9MjeaETXQ91AyjT1RqKYKj
	 oypd2mKKS1bRokCXxCDSS9Jo1QBki/317tqxOELw8XkJMiE/5/o4986DkhiVaisGiQ
	 OhLmOJggMqS2t8I+bscm/oPaxhtXFGkXaZcsqXotUijrXP/R0vLusmyx85J9bhsYmh
	 mUe8U0TD4gqbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 877EA4E2A6;
	Sat, 28 Nov 2026 23:17:25 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 23:17:25 +0000
Subject: [PATCH v2] scsi: be2iscsi: fix NULL pointer dereference in
 beiscsi_alloc_mem() error path
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-b4-scsi-be2iscsi-null-mem-array-v2-1-78a10bdf86b4@gmail.com>
X-B4-Tracking: v=1; b=H4sIAARhC2sC/42OQQ6CQBAEv0L27Bhnowie/IfhsDuMMIYFswNEQ
 vi7gB/w1pV0qns2ylFYzS2ZTeRRVLp2BXtIDNWurRikXNnYk00RbQb+DEoq4NnKHtqhaSBwABe
 jm+B6IuYSy0tOuVkt78hP+ewLj+LHOvgXU79pt0Yt2ndx2i+MuPX+XxsREDJLaept7nyG9yo4a
 Y7UBVMsy/IFTSWDKeAAAAA=
X-Change-ID: 20261128-b4-scsi-be2iscsi-null-mem-array-70ceed1d59c9
To: Ketan Mukadam <ketan.mukadam@broadcom.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795907844; l=3057;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=ZzPGJQjzHbMHWDARu6CofuYmgi3cNJiMSWgHHEBnW60=;
 b=/2GCPF8/VvOZQDpa0voeXfIBSaEs0dpmwbRkdE6mXqwOMebjr9atuazlZd4SFRuvdcRRq6FKH
 nEZeL0q6T48BjkM2tQNtJfJ1U8cm3ocyFgKBQE4uHZQDyWDsaoicK5y
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
Reply-To: takano32@gmail.com
Content-Transfer-Encoding: 7bit

From: TAKANO Mitsuhiro <takano32@gmail.com>

In beiscsi_alloc_mem(), both jumps to free_mem occur while the current
mem_descr->mem_array is still NULL and the j DMA fragments allocated for
the current descriptor are stored in mem_arr_orig[0..j-1]. The error path
dereferences mem_descr->mem_array[j - 1] directly, causing a NULL pointer
dereference whenever j > 0, and also skips freeing init_mem[0].mem_array
when unwinding earlier descriptors.

Free the j fragments from mem_arr_orig first, then unwind and free all
previously completed descriptors from i - 1 down to 0.

Fixes: 6733b39a1301 ("[SCSI] be2iscsi: add 10Gbps iSCSI - BladeEngine 2 driver")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_BE2ISCSI=m
(make W=1 drivers/scsi/be2iscsi/be_main.o; 0 warnings) and checked with
scripts/checkpatch.pl --strict. Checked against linux-next (next-20261127)
and lore.kernel.org for duplicates. Not runtime-tested on OneConnect
hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
Changes in v2:
- Add Fixes tag pointing to the initial be2iscsi driver commit.
- EDITME: use bulletpoints and terse descriptions.
- Link to v1: https://patch.msgid.link/20261128-b4-scsi-be2iscsi-null-mem-array-v1-1-82c66b29ab81@gmail.com
---
 drivers/scsi/be2iscsi/be_main.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa..b420715ea 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -2555,22 +2555,22 @@ static int beiscsi_alloc_mem(struct beiscsi_hba *phba)
 	kfree(mem_arr_orig);
 	return 0;
 free_mem:
-	mem_descr->num_elements = j;
-	while ((i) || (j)) {
+	for (; j > 0; j--) {
+		mem_arr = &mem_arr_orig[j - 1];
+		dma_free_coherent(&phba->pcidev->dev, mem_arr->size,
+				  mem_arr->virtual_address,
+				  (unsigned long)mem_arr->bus_address.u.a64.address);
+	}
+	while (i > 0) {
+		i--;
+		mem_descr--;
 		for (j = mem_descr->num_elements; j > 0; j--) {
-			dma_free_coherent(&phba->pcidev->dev,
-					    mem_descr->mem_array[j - 1].size,
-					    mem_descr->mem_array[j - 1].
-					    virtual_address,
-					    (unsigned long)mem_descr->
-					    mem_array[j - 1].
-					    bus_address.u.a64.address);
-		}
-		if (i) {
-			i--;
-			kfree(mem_descr->mem_array);
-			mem_descr--;
+			mem_arr = &mem_descr->mem_array[j - 1];
+			dma_free_coherent(&phba->pcidev->dev, mem_arr->size,
+					  mem_arr->virtual_address,
+					  (unsigned long)mem_arr->bus_address.u.a64.address);
 		}
+		kfree(mem_descr->mem_array);
 	}
 	kfree(mem_arr_orig);
 	kfree(phba->init_mem);

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-scsi-be2iscsi-null-mem-array-70ceed1d59c9

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


