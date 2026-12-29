Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581254;
	b=tyiG6d4LYOA6zzsIJAASUSxXBs4ABywr5eLtIGW3Ci6dP2MMflQWczJTCcGSRuEGpU/I
	 dJJI/Y5LPiER/+TCFp/S+GGl1h+OOHXkowKr5J2ec98b2cHijZYXiaPhmo4k97QsMZBBG
	 6upkklFOkvnysnSBOzp8nrRkzde0VRbtlGyPVVyxVFN2Kr1m454xnUUXBwJfpY0M+XZDW
	 Gg2liXtyQ+XEXxbDGFXuDt0tlGe2ZBtn5NltvNC9evwoRf/Osu7c2NXOxtc/f2bxIaI/0
	 /qQH2Ry4iVcvhGTHiVFZ4WvdilPkzqJol/MDKvOVrEZXMMKH7O+jO6g0VvLhD9wEz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XYp1VF7oMCe2u4QmzdLW8hM2wBOaW6i3805oBV8htvE=;
	b=KqFOJqj25Zb3McuUbLhvFzE5AdH7syzPkjURBtrzHRDNJ4KvVr8RGA0h3mNCLqCPhQJm
	 kfr0On6aNslYazpVaNeMGqFOWeXuuXMXONIsOIq6igftjz3vbqiCbCVI+OgkGme1RkerB
	 uffXL3bz9ILC/ijXwd2ahb3iyCy0sPGBOTUHB0qRV/ig7gZ99SGcclqXWiILkH0cZ8dK8
	 Rg52+oTYt2tUXtp6Ju4t55TqfR2ydNMFQOOVr/+lj5HUHoSyQRrCwAp+XcCfJKwxTnZTU
	 V2PjxUYCuvpbKkmrnuDucm2GDHCOffhRGgScSfyfTJpPk83KoovHeoD/L1RUiZJXteg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0J3J9jO;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795DF606A335
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 21:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795DF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0J3J9jO
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86667bee4d4so3723296a34.2
        for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581252; x=1799186052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYp1VF7oMCe2u4QmzdLW8hM2wBOaW6i3805oBV8htvE=;
        b=E0J3J9jOFfpEukQCgrMDhPHRzhYi+ZqVFyQnMCi8SKTuJgDdMnueDQNDC1xTjtfyur
         i9VD78cklSHJThd+9RsV3vz2BZNqIQLII6LAg96oV00VGv6THjHT0y9gfcc15Byid5do
         D/sPjeDDOsK4bnmetUaWIq2gpdexsWL+h/eX9NZBlFUFk2kcBaqei1PmPULt7n+yUppE
         e6zhhQH+4dmtoLaWWhLY7rH23N3Qj2IHU441oXDg7p2yKtX9BZXMtpSWZx0trjtd50gH
         BpmrhZn5tkCAOwDvJymxggHgQ1Nc5mChZqwPNSttUQXSiAplEMyxOY/H/4piXG9cHGGm
         HyyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581252; x=1799186052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYp1VF7oMCe2u4QmzdLW8hM2wBOaW6i3805oBV8htvE=;
        b=E+KiJE/KjTKkW+G3YGBzzDXXptQZ8qTuAw2P4L8eTJskdXhU6FSNngaQ338yPaTiY3
         62LO/rNfr9+0axB27pe/NPZTnalxRg27o8OjVDqLSaYd7DcFF6eq2KgzCYkz8h+f7FJm
         HLOndh+flKS7vo/OpPyGo7YVjrw6Nt/pTM+VkWijAtwwTTUjxFUNPKDy/Xf6rBOi/Tyg
         1N9pI/nSOuHXTvMeo3QU29JME09dhTADZgt1GYBgj+y6I4XZoidX28DtmjnOnbOHpR+F
         Hq2lBpTJ3q3JlZSVGcoCeRlo/9SIbxSGdE/PN+ziHBHns908H1tu1ipC8l4arCUyS7Pk
         Urqw==
X-Forwarded-Encrypted: i=1; AL+hErHBVGb0JyRPFeBgKLYW5U0nVwFfWfEulEMNSK0j+iOKUoP/sRvwGLdpxlSO9Wb6Yxk7C+0QCTxJcaQC@vger.kernel.org
X-Gm-Message-State: AB4q+uFUxSCbJK4oxBVhIVc37YPsGfpd/EVAfHmxNmmzSRhlgcQuVVq7
	HDF5XWrdvmDqeUjmnydbyskq6ck9Q1N4RSz/CXNvqbsnaU//X72i+nWZ
X-Gm-Gg: AZFdTZcK415u56zUjJi+oQktDCNLkGbFCZiK+B1SwnwBsrZbzhKGvqEzR6pkZvNb2ZG
	Ak2CumKrHZigurkkJPbwHSvDJ4Hifo1eLiZfC5ulYmIa3mXiXlG2idkx391bakhjwAHoPT0Ynyh
	6DJqaStxVqJjHC8xgZzyCmWF0tm7fRak3vfKKC1dX6WYNM/7XQw8syP+XxQdH9DiYYNy+406ltD
	r3aIB0q7iV8/Kp5b1XZmLQlRtML2s9hIL4d1/7DVllelwkTMaNeuSVLuuo7GWKaQ0Xmku+9nu+5
	+hEQdUIefR/xF7rbHuZ++d+MV/woZkup/Q+bU4xzPWb015GllQ0yE9aL3QWLOufZfHGg0aSSNfq
	guryw8T7G6A4Zms48Z674anlBCOy202FZHyj4PhLiG6daVQKdvGX5PeOeX8J/gUgAK8ZlAXzI8m
	ZIv45lMxmOAjlH1UQXU1bRoH0J4bxZ04GQhMNkByQ+a9B0hl5v6QEIJ+9CJ+wV58R6ygVqSoXWa
	xYiEqFgZ3Nzb/tefLoWSw6HrW3FJ0SugoUr0Ylq1Mbt/zeV7KNGxSc8ZCc38038IGZG1Fpdkynu
	3qTQw9V784Ac9P+P738gLmvgKkvqJIVNIOAoCg/X627xfHoenx8/xMw8JuLRCT/e4Z/gmJzmygg
	IfdwxDJwKrQnA4ioTRV1w1PZfHIyenoDKMNzZNqhqyF7QtfUzsV5lAugBESMkPvVlaR8rowhoUd
	ekcL/degiG5KCN8w==
X-Received: by 2002:a05:6830:254c:b0:868:7443:f837 with SMTP id 46e09a7af769-8687443fcf3mr3000697a34.6.1798581252357;
        Tue, 29 Dec 2026 13:54:12 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm31045149a34.12.2026.12.29.13.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:54:12 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] scsi: virtio_scsi: Set up the queue locks before finding the virtqueues
Date: Tue, 29 Dec 2026 21:53:58 +0000
Message-ID: <20261229215406.334549-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtscsi_init() initializes each queue's lock and records its virtqueue
only after virtio_find_vqs() returns, but the virtqueues are live inside
it. A device that sends a used notification that early (the spec forbids
it before DRIVER_OK) makes virtscsi_vq_done() take an uninitialized lock
and use a NULL virtqueue pointer. On restore, the pointer still names
the virtqueue that virtscsi_freeze() freed.

Initialize the locks once in virtscsi_probe(), before the virtqueues
exist, and let the callbacks use the virtqueue they are given.

Fixes: 139fe45abc22 ("[SCSI] virtio-scsi: split locking per vq")
Fixes: 10f34f64d3a5 ("virtio-scsi: push vq lock/unlock into virtscsi_vq_done")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

This only hardens the driver against a device that breaks the spec. It is
the same kind of change as commit e4e0c57b3ba9 ("virtio_blk: set up the
queue locks before finding the virtqueues").

Tested on 9e74372f2d5d (x86_64, KASAN, KVM) with a QEMU changed for the
test: it writes one used entry the driver never asked for and raises the
interrupt as soon as each queue is enabled.

- Entry sent at probe. Without the patch, 3/3 boots panic:
    KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
    RIP: 0010:virtqueue_disable_cb+0x1d/0x250
- Entry sent only on resume (pm_test=devices). Without the patch, 3/3:
    BUG: KASAN: slab-use-after-free in virtqueue_disable_cb+0x1fd/0x250
- With the patch, 0/3 and 0/3. The core reports "id 0 is not a head!",
  the queues stay broken, and the guest keeps running.
- Normal device with the patch: disk reads work before and after resume.

 drivers/scsi/virtio_scsi.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/virtio_scsi.c b/drivers/scsi/virtio_scsi.c
index 35731b18c519..dc0b79d8d99a 100644
--- a/drivers/scsi/virtio_scsi.c
+++ b/drivers/scsi/virtio_scsi.c
@@ -178,12 +178,12 @@ static void virtscsi_complete_cmd(struct virtio_scsi *vscsi, void *buf)
 
 static void virtscsi_vq_done(struct virtio_scsi *vscsi,
 			     struct virtio_scsi_vq *virtscsi_vq,
+			     struct virtqueue *vq,
 			     void (*fn)(struct virtio_scsi *vscsi, void *buf))
 {
 	void *buf;
 	unsigned int len;
 	unsigned long flags;
-	struct virtqueue *vq = virtscsi_vq->vq;
 
 	spin_lock_irqsave(&virtscsi_vq->vq_lock, flags);
 	do {
@@ -202,7 +202,7 @@ static void virtscsi_req_done(struct virtqueue *vq)
 	int index = vq->index - VIRTIO_SCSI_VQ_BASE;
 	struct virtio_scsi_vq *req_vq = &vscsi->req_vqs[index];
 
-	virtscsi_vq_done(vscsi, req_vq, virtscsi_complete_cmd);
+	virtscsi_vq_done(vscsi, req_vq, vq, virtscsi_complete_cmd);
 };
 
 static void virtscsi_poll_requests(struct virtio_scsi *vscsi)
@@ -212,7 +212,7 @@ static void virtscsi_poll_requests(struct virtio_scsi *vscsi)
 	num_vqs = vscsi->num_queues;
 	for (i = 0; i < num_vqs; i++)
 		virtscsi_vq_done(vscsi, &vscsi->req_vqs[i],
-				 virtscsi_complete_cmd);
+				 vscsi->req_vqs[i].vq, virtscsi_complete_cmd);
 }
 
 static void virtscsi_complete_free(struct virtio_scsi *vscsi, void *buf)
@@ -228,7 +228,7 @@ static void virtscsi_ctrl_done(struct virtqueue *vq)
 	struct Scsi_Host *sh = virtio_scsi_host(vq->vdev);
 	struct virtio_scsi *vscsi = shost_priv(sh);
 
-	virtscsi_vq_done(vscsi, &vscsi->ctrl_vq, virtscsi_complete_free);
+	virtscsi_vq_done(vscsi, &vscsi->ctrl_vq, vq, virtscsi_complete_free);
 };
 
 
@@ -427,7 +427,7 @@ static void virtscsi_event_done(struct virtqueue *vq)
 	struct Scsi_Host *sh = virtio_scsi_host(vq->vdev);
 	struct virtio_scsi *vscsi = shost_priv(sh);
 
-	virtscsi_vq_done(vscsi, &vscsi->event_vq, virtscsi_complete_event);
+	virtscsi_vq_done(vscsi, &vscsi->event_vq, vq, virtscsi_complete_event);
 };
 
 static int __virtscsi_add_cmd(struct virtqueue *vq,
@@ -828,7 +828,6 @@ static const struct scsi_host_template virtscsi_host_template = {
 static void virtscsi_init_vq(struct virtio_scsi_vq *virtscsi_vq,
 			     struct virtqueue *vq)
 {
-	spin_lock_init(&virtscsi_vq->vq_lock);
 	virtscsi_vq->vq = vq;
 }
 
@@ -941,6 +940,12 @@ static int virtscsi_probe(struct virtio_device *vdev)
 	vscsi->num_queues = num_queues;
 	vdev->priv = shost;
 
+	/* The callbacks can run as soon as virtscsi_init() enables the vqs. */
+	spin_lock_init(&vscsi->ctrl_vq.vq_lock);
+	spin_lock_init(&vscsi->event_vq.vq_lock);
+	for (int i = 0; i < num_queues; i++)
+		spin_lock_init(&vscsi->req_vqs[i].vq_lock);
+
 	err = virtscsi_init(vdev, vscsi);
 	if (err)
 		goto virtscsi_init_failed;

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
-- 
2.56.1

