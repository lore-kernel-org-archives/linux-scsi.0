Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798002733;
	b=cP3f+qB27UpdcKknFpjHU7CS8hNwHYVhmA/epT0eDwTaTc894kTNNhynKo9O5k8HXvEo
	 Gjf3Jgl60aw7LGZBCo5QjJBGaiyxPPTilGzU0cNiOcr6BYZv2Ml+89zhem8oh1gXU1jq2
	 5U2crPodemsYBA01ab2aIa5bWCPLHQSv8wIAz935R/x6e7eJYrsnKoUi+wPt11abPpxU3
	 UCKqRIyUMZ6DTu7ZmGjXsr0UHTJpREs/KA8Jc0hCCgYX9yCvQJNowvxstBp8adEWgHoP/
	 ALLv4nIMg73lnKhAVRkTWKTYiCqCntV3pEIWzhDeLqwrY7mrT9FeMlr9Ed1etGJuGrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002733;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bQ69qH/4NHX6c1rofdFRt53xX/Kvx4fNqwEr7LB8nVg=;
	b=VHA3qx3jRVdthYwuqgX93B7qMripJijQLr8xLEjbDtwauHkua990anZeiq5T0WA+zHh6
	 YrQPUKoaTZgps6BpGtSrhbEKQwsbjQ027ho6GXmqCB817czN3D+Fmg8d+l2tzcgqqc1Xw
	 NtM5JySnEXO+gwAq9/oFWuKKlzScxG7ufSzNiOCAnuQUjcWfqSObKKsV9N2otgsDqh7t4
	 hnavut1aXObArtyLZ+4+/5jKD/hilZqcbFGPNr+CL5w4YhOR22PmWyZo2ZBIizVlZKdQ0
	 pKB5S+NHXA1kxUZQj0tfI3+zd4HyjLW7po4rguMBrG7LpPE00TXRIAuNxB1LjXZ2Pig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMXGOhi1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF31606A333;
	Wed, 23 Dec 2026 05:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMXGOhi1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798002732;
	b=p8ldxaflrcyKziM/Z/vOc5pPAqT0/BGv+nxwkxoIQkGRTtA3iQ3ZERl3n6uK/IR+kahx
	 7tF9E5tkdB+gskxYxvXnLjmeCBFzQaUv/boE8sp9sbgcUnX1qK/wqPfNdl7g+G1gqw5TR
	 grsY+F6Pef3+NAP7BBMrgno/LRL2uGK5KR01Jr4ug3g2iFhZk1ViM7kM6Rqz3zCPz/9TE
	 WaOI0Aid+rIPB4fkq9d2FJOTS4EvLnKDlXaLye3hUpXHd4ZeQ4DCLuLFDB9DnicLbH0ot
	 w4Ey5d5UCpBY2hkWZjrNEbp2YIFcMV6xNcJQBOdVBJqOBcIRardT91Wwwi9eP4qntDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798002732;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bQ69qH/4NHX6c1rofdFRt53xX/Kvx4fNqwEr7LB8nVg=;
	b=wG3FAnsIJTGuD343emMSCNUGRWqkEeLMoQudmhKRBEHrrSehSoP6rMRmi8SFEntAi7GM
	 egID90KnSvw8F54P8k+c85t8dtriaQyolwCQ+jsnq3Cr772xU9OL9O29FUGuSjuHkNWs/
	 W92ZPzQSaNA/0R32OjhWMmh1TGremPK2zwkczVM1jHXdd8YUASn7ZQfrjV0WJZ4pbkE2T
	 eDtlm/yZp7+k6jGD0fhW6DbVZt4fh2p1veLWm+ZzXzHCO3Fyk73d72FowhPoLfQpAX8Bc
	 ZLG6OCIK6W3nJh9vpWNAJ3Xo28hTSvoUB9vOPQfJNfvlneW1zO5Y+07RGDUYj0fwVGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 11B5D1F000D9;
	Wed, 23 Dec 2026 05:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798002732;
	bh=bQ69qH/4NHX6c1rofdFRt53xX/Kvx4fNqwEr7LB8nVg=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=JMXGOhi1uE+mWaOFPcK4kpQLaarudKeIWHRjCFwVGTlMnd9PtjMG+l0fTbqymDMrc
	 TXV3gxkyUBNmhNBj/es7rRTDQ5oqpon6MBcJq9Q+eAsCZkKwQu1s42SJU0wCumJzk7
	 V67Qh1iSZZqnFqfwNcztBJBrvoaKfqLCW+e/AQpsYShN6ZQy/BnYxJR8hCXReZLfPl
	 0Q9ZCNw8tIFFDIXl0zFjl0Y8R1HYU+x7Tvi55FoVc2P/+rgZwRnpyad8BuCpE7wV2g
	 adOzBEgMXZRmoLNJ6hlS+znbtAgh+sfHi+h7DwStGqH8CMzlo1vgEzJvs7jhHLdwx9
	 X+5RZY0TlpIPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 655CE56DD4;
	Wed, 23 Dec 2026 05:12:11 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Bodo Stroesser <bostroesser@gmail.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: defer ring free on configure failure
Date: Wed, 23 Dec 2026 13:12:10 +0800
Message-ID: <20261223051210.505-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798002730; l=3637;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=acBuzcnQLfHYnjp1M1yfBnWB10eo2Ch1aAD44IHYDPs=;
 b=k600PfEc9Sd++3TzIyOIXmH6/j4ama2rPW8R2rkYP15LAsy9dP74+4dkmqc6NrWZXcMxrzl+z
 11HwiDBUD67D9VEQuBQR4M7SMTQfjpL+J2aTGKgZloOoghT3AvTC5TS
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In tcmu_configure_device(), uio_register_device() exposes the UIO device
before tcmu_send_dev_add_event() waits for userspace to handle
TCMU_CMD_ADDED_DEVICE. Userspace can open and mmap the UIO device during
this window, taking a reference on udev->kref via tcmu_vma_mapped().

If tcmu_send_dev_add_event() then fails, the err_netlink path unregisters
the UIO device and falls through to err_register, immediately calling
vfree(udev->mb_addr) and freeing udev->data_bitmap and info->name even
though an active VMA still holds udev->kref. Unregistering UIO does not
revoke existing VMAs, so a subsequent page fault in tcmu_vma_fault()
calls vmalloc_to_page() on the freed mb_addr, gets NULL, and crashes in
get_page(NULL). In addition, skipping tcmu_release() after UIO
unregistration leaves udev->inode stale and TCMU_DEV_BIT_OPEN set.

Unregister the UIO device before dropping the configure reference, clear
udev->inode and TCMU_DEV_BIT_OPEN, and defer freeing mb_addr,
data_bitmap, and info->name when kref_read(&udev->kref) > 1 so active
VMAs remain valid until unmapped (cleaned up by tcmu_dev_kref_release()
or on a subsequent enable). On re-entry to tcmu_configure_device(),
return -EBUSY while a VMA still holds a reference and release any
leftover buffers once the mapping is gone. Also serialize
bitmap_free(udev->data_bitmap) under udev->cmdr_lock in err_vzalloc.

Fixes: c22adc0b0cbe ("tcmu: fix crash when removing the tcmu device")
Cc: stable@vger.kernel.org
Signed-off-by: bin luo <luob87709@gmail.com>
---
 drivers/target/target_core_user.c | 35 ++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f..cd51cdf 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -2214,6 +2214,25 @@ static int tcmu_configure_device(struct se_device *dev)
 	size_t data_size;
 	int ret = 0;
 
+	/*
+	 * If a previous configure attempt failed while userspace still held a
+	 * mapping, defer re-enabling until all VMAs have been released.
+	 */
+	if (kref_read(&udev->kref) > 1)
+		return -EBUSY;
+
+	/*
+	 * Pair with the release semantics of kref_put() in tcmu_vma_close()
+	 * before freeing buffers kept alive from a prior failed configure.
+	 */
+	smp_acquire__after_ctrl_dep();
+	vfree(udev->mb_addr);
+	udev->mb_addr = NULL;
+	mutex_lock(&udev->cmdr_lock);
+	bitmap_free(udev->data_bitmap);
+	udev->data_bitmap = NULL;
+	mutex_unlock(&udev->cmdr_lock);
+
 	ret = tcmu_update_uio_info(udev);
 	if (ret)
 		return ret;
@@ -2306,14 +2325,28 @@ static int tcmu_configure_device(struct se_device *dev)
 	return 0;
 
 err_netlink:
-	kref_put(&udev->kref, tcmu_dev_kref_release);
 	uio_unregister_device(&udev->uio_info);
+	mutex_lock(&udev->cmdr_lock);
+	udev->inode = NULL;
+	mutex_unlock(&udev->cmdr_lock);
+	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
+	kref_put(&udev->kref, tcmu_dev_kref_release);
+	/*
+	 * Userspace may still hold an mmap VMA referencing udev->mb_addr.
+	 * Keep the ring buffer and metadata alive until the last VMA closes
+	 * (freed via tcmu_dev_kref_release() or on a subsequent configure).
+	 */
+	if (kref_read(&udev->kref) > 1)
+		return ret;
+	smp_acquire__after_ctrl_dep();
 err_register:
 	vfree(udev->mb_addr);
 	udev->mb_addr = NULL;
 err_vzalloc:
+	mutex_lock(&udev->cmdr_lock);
 	bitmap_free(udev->data_bitmap);
 	udev->data_bitmap = NULL;
+	mutex_unlock(&udev->cmdr_lock);
 err_bitmap_alloc:
 	kfree(info->name);
 	info->name = NULL;
-- 
2.43.0



