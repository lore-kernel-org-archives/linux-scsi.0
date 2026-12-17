Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478670;
	b=ORd4QTAvHzsKKsKg3uQerJBkb4s8NYjJ/segrmsaI4nCKreW9F4OoGnf/f9W8dCkBPPI
	 nZuPPIRPOHMPpkevKavXSteExfUe6QgthlcaSn7qgv6pM5j9MREXvnI2l6DoqmfTxx+UK
	 atNimbUJ8KtUeutjRHQjSnxreQYNw+eLBDaD9H7QtVhlgBhInQbhpB42TpsVYrzu5aiL+
	 VK4ozlvVtGTcF3MtsFHxb6Dev4+oaJQKbn08eA013WDtXail0S+6ouYl+i5hQZO5Nc6aH
	 PlCGk+qznhXCMrn+Tdw0JM3Z9h0BIdq7KcCnFdj38ennZokoejIHLhvzEOF5jEE6ozg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478670;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ShIs3XSSqQH3M14Nu+4qR+ZY+WE5AKBxYyziavxT2/w=;
	b=y5YuScp26jUAi2EDDHzQPOcqpun3DVVHtrE71j/s6llODWNJ68vI1Cym3twAOBbDfiSW
	 ok4jTnLkt6ks9HSyK+48SbOGyJM6ArXdvvezhhJeTkDB2Vl8p/4Uwni/CgQZ5d8FyapoH
	 xlwsGj8Knietspo+QRodfZbPRRxa9W94WgwqpxPlVpKn+qyluNcESF8T6gQ++dJxs5IwL
	 t985aXICvgd7151E1yisz6b9VOa3J+/wWqslCaK5LMVQMBDtKMob+wHbmuq2+gSTdCE2w
	 y6NIrlZ2o7k4xHjx5w0pJlWo1G3JfWaqC41VP8/RjGJgu2Hrf1QgAb17HLfcW6jBIVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPhc82jG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2CB606A320;
	Thu, 17 Dec 2026 03:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPhc82jG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797478670;
	b=uUmfEUHJjylJ014mCgQsS7guMv9MsOOo+xNKvYzBCIf2Im6nfrodjp8UuTn76ZmvnyhN
	 xNIhGSUKTc9/dAQZdnG/xrgLHHqPgNr31uF76IilwQ/TT0dQ+F7EkF2SCa9FPhhWyqaC5
	 avHrnQA5MdC9yb/S2Lwp+LibQMg0mB584TWSh44SvX0Vik3SiUjpEfL6UySyISV0OMkUj
	 RCq2Lj8R4EZVd7rc36AjxmzUdU2sLVrLAMDjHL8VlPA93I6IReiI+4pLN0+90Ar4pufiZ
	 raBTcnQajKHmmeHjXLEgEmcyTX9PPERGTexpr8Rn5N0yI4R4Dklzaqxcwlq4cMLUznQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797478670;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ShIs3XSSqQH3M14Nu+4qR+ZY+WE5AKBxYyziavxT2/w=;
	b=a6Glt9UYMo6oxLRmXoedD4wqv7xLa+Xf2EOeGm/JlxgT5IBhBv01MrntLbt32saJw98u
	 HefOYTC4Ikua0lJB0S9ZQVNGQmKibCGbqm2ttZNRUxTXSEfMfkzuzmHVvyAFN8LiZyaDr
	 o1KQiWh+g3UelG+iirrQ1qd6K8bw6AlilKWEkwtv4EnaW/alcpG2s7z+6Gq/mwuqKVpXB
	 yjLHs+BADU4JapHifyeQnaTDPPelIXSOO0Djs2cz9NWQRmekSwVytNfXRtFibjz1P11hQ
	 LTfZuieRCALZ7H9ejZKwvqnVoFmnDzcA+ynlwHhDjj00dvTPE3tUgDPDLAc42UUl6Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEFC71F01564;
	Thu, 17 Dec 2026 03:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478670;
	bh=ShIs3XSSqQH3M14Nu+4qR+ZY+WE5AKBxYyziavxT2/w=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=FPhc82jG6fCaPINkgbYlaa1pDrRxlBTYSMMGKOS18YsRYhzm3nejsTWo/kgmmGqXu
	 EZfJyagLv2n8PVpHulh7DV7xOkgXkyIFDoepd2YeideStyOZltIw8rGKHKPyLi8KEt
	 9PjY/+dxIaWgr0tPCPt7nvV6SWyPv0q9Y9taL2Z4bYyyyyEwxnFHrT7GmLCXXO9cPu
	 Gd0JT38KtZVdN+pBoko0LBJm/c9vTOGkAw4joCsShDjuj6yOHMZApmtOv4pgj42J05
	 lpuUH1jfSQxdZLGl5la/o9pRMq8c+IRDOF6tAghzvBagdYTFhAc0mb4ED5ZHTEEZo8
	 baueeWY+y5kVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F7B054A1C;
	Thu, 17 Dec 2026 03:37:49 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, 
 Douglas Gilbert <dgilbert@interlog.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 0/2] scsi: scsi_debug: Fix debugfs fail_reset UAF and
 missing .owner
Date: Thu, 17 Dec 2026 11:37:47 +0800
Message-ID: <20261217033747.496-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797478667; l=971;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=2rxC+WSE6r65kef3dlp2nBqmqJUud9PiqdYaKSdXBjs=;
 b=ty94t/6GxRj4/p1H0dRhQrFTo5InxeYBDJBFz98UPPKSLb+wcg36DpRA4v0auvvmX4EmVXv86
 8ukC37ZkoLrBRQ2L3A6lBM0ElhuIY8NpLpp2qDgUW51zGqTJOEJTQnY
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This two-patch series fixes debugfs lifetime issues in scsi_debug:

- Patch 1 fixes the slab-use-after-free in the target fail_reset debugfs
  handler by passing targetip directly as inode->i_private and accessing
  targetip->reset_fail with READ_ONCE()/WRITE_ONCE().
- Patch 2 sets .owner = THIS_MODULE on sdebug_error_fops,
  sdebug_corrupt_fops, and sdebug_target_reset_fail_fops.

Changes in v2:
- Split into a 2-patch series and added Patch 2 to set .owner = THIS_MODULE
  on the three debugfs file_operations structs, as suggested by Bart Van Assche.
- Re-tested with W=1, checkpatch --strict, and QEMU KVM (KASAN + PROVE_LOCKING
  + DEBUG_OBJECTS) regression testing.

Bin Luo (2):
  scsi: scsi_debug: Fix UAF in target fail_reset debugfs
  scsi: scsi_debug: Set .owner = THIS_MODULE on debugfs file_operations

 drivers/scsi/scsi_debug.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

-- 
2.43.0



