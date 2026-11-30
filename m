Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079913;
	b=nIDHo4FeUqBgFmnTxk8Hcgi2LXX2B4+qCL/xHpfCR+vDqTM2SEmDNWoOvcok3bzzs2wv
	 xJ9JuZQpW5vG4IpK5nXexJiQpvhbNZlg4OcIiPpqnHsEyWnrgtwkLfUZx8Rpao9jTimv/
	 Md8YWpWvaYzasdnW7DYWeJopgnILW9w5SBoZh2x0iVVYeXhkDgcyP5eaEURF9TLEnKRtt
	 RpVeNwln1P3FY/svOS0CXjq2eU1Ti79H7+VUAlKsL56352z6o2lBZoUKBEsmXBQ2fDw9X
	 PyceQn73CRwKifB25M+GPXehKkquU4tHqHNaXjLPoeVc2tjjWO9nFCEjib1UFj/hWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079913;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=96LbFjZCfow+ikMGfTBX7mMQepmFOGRM0Im2x0X0CyU=;
	b=Ub4kWE+l4ksh9cOuXBzEt/tnmciDFVjFdPVucWQLHiN/lyPCRom9EJZlVLby1yFRbLp4
	 N0BS/eFazOhLBj70H2GO7U9M0Bkkwzh+/LRH+wjkJ/8v0RQ59jeSOxNvZGTr6C36vxav+
	 jyvjrw3++UEycX5ZNT/o3BvpuYj5S0mT7QjKK+eicgP3icnH9DZGXDLfvs8FvgFgqjMoM
	 g5IkgkeaeG9PJnkCpOvvDRxcWub/eAnAHwC9kDPCQmE4mjRPtRBeyf1sTgTcmlS0vIy9U
	 Xaode/QdCRXn9GXIjyizGINEECQOxPh/p4jdN1L++Ezapy9v3SdaMvMmV0qh04z2yww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b="180Sy/eb";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=c2mRHPnV;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF1B606A32E
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 23:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF1B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=180Sy/eb;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=c2mRHPnV
DKIM-Signature: a=rsa-sha256; b=180Sy/ebZeeZY2teF4G3k3yAZYnxhNfITXRSWzTIoFsrwP3fWLRZ3WEhk0HxCmgseReQwc3tWk5YoU7lDAkbPqAWuFjgyXcdbUFXoI3lqmt8EgiWNOyk00S9JQgHHoQU2t+s3ziRGX+rpmzjRIt+Td++TlCmcGePcwZtLlh1JOsdt5rm+Bx4v8prctGbp07rGNfGi73mLHIry+lVzQitxYv5ESdETDtK1yrTLp8w2TK2dJXRlnrQ24CT1Dt0u7oG44EzpFqHJIWiKJzkzUevZ3KS/chxIh8Gwd6kKVxVV67LmqvxIeMBNkF1Y8VgRF0gLZFN6OULEkkPnI6mbb5mXQ==; s=purelymail3; d=atomlin.com; v=1; bh=IfvBUBTj1YGjleve5QVfv0OvXvdAzcT4589xlro7ZYY=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=c2mRHPnVCUcL3FsE98WU76Br3occB7n/twk2iZiExsm5zcNytvneCVDD6Gc3SFa5waXRMdC495ueqoZJ5Y6exsTusWpXpFS1NtYKorK0WANKBijSckxIuJQzDPcBTAaw7uNdg7GKWg1UgqBDJ3Q/6fhaazHFV6Q+ojYLBT0qeCvf0ntYlZZ73v9DdOi0Efwya4Q94FbPkl6poow38AvK6rCwdgZ7FI+fEd2f/POAuojeXzGFN1mBeXNaTQxC7sVRe73lyrPbOcljchk9d1b9LurH5DNFRDgMSFkyiq4etwEeeT9vwRptq7X2a7kOajBqHisLjLxos3O96StyxXKmOg==; s=purelymail3; d=purelymail.com; v=1; bh=IfvBUBTj1YGjleve5QVfv0OvXvdAzcT4589xlro7ZYY=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 375885390;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 23:03:43 +0000 (UTC)
From: Aaron Tomlin <atomlin@atomlin.com>
To: axboe@kernel.dk,
	tglx@kernel.org,
	aacraid@microsemi.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	frederic@kernel.org,
	bigeasy@linutronix.de,
	gmaglione@redhat.com,
	vgoyal@redhat.com,
	stefanha@redhat.com,
	miklos@szeredi.hu
Cc: atomlin@atomlin.com,
	dwagner@suse.de,
	eperezma@redhat.com,
	tom.leiming@gmail.com,
	ionut.nechita@windriver.com,
	corbet@lwn.net,
	vincent.guittot@linaro.org,
	mingo@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	akpm@linux-foundation.org,
	steve@abita.co,
	sean@ashe.io,
	chjohnst@gmail.com,
	neelx@suse.com,
	mproche@gmail.com,
	nick.lange@gmail.com,
	marco.crivellari@suse.com,
	rishil1999@outlook.com,
	linux-doc@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v18 6/9] virtio-fs: honour isolcpus=managed_irq in queue mapping
Date: Mon, 30 Nov 2026 18:03:37 -0500
Message-ID: <20261130230343.377682-1-atomlin@atomlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130212830.373057-1-atomlin@atomlin.com>
References: <20261130212830.373057-1-atomlin@atomlin.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Since commit df28040c7f24 ("virtio_fs: store actual queue index in
mq_map"), fs->mq_map is zero-initialised to 0 (VQ_HIPRIO, the
forget-only virtqueue) while virtio_fs_map_queues() populates entries
only for CPUs in get_vq_affinity(). When isolcpus=3Dmanaged_irq restricts
managed interrupt affinity to housekeeping CPUs, isolated CPUs remain at
VQ_HIPRIO; requests submitted from them are treated as forget objects by
virtio_fs_hiprio_done_work() and freed via kfree() without calling
fuse_request_end(), corrupting slab state and hanging the caller.

Cap fs->num_request_queues to the HK_TYPE_MANAGED_IRQ housekeeping CPU
count when enabled (or num_possible_cpus() otherwise), use
group_mask_cpus_evenly() in the software fallback path, and spread any
unmapped possible CPUs across active request queues so every possible
CPU maps to a valid VQ_REQUEST queue.

Acked-by: Frederic Weisbecker <frederic@kernel.org>
Acked-by: Marco Crivellari <marco.crivellari@suse.com>
Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
---
 fs/fuse/virtio_fs.c | 99 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 76 insertions(+), 23 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index d247a02cdca9..1cc39bbfc298 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -9,6 +9,7 @@
 #include <linux/pci.h>
 #include <linux/interrupt.h>
 #include <linux/group_cpus.h>
+#include <linux/sched/isolation.h>
 #include <linux/memremap.h>
 #include <linux/module.h>
 #include <linux/virtio.h>
@@ -923,40 +924,89 @@ static void virtio_fs_requests_done_work(struct work_=
struct *work)
=20
 static void virtio_fs_map_queues(struct virtio_device *vdev, struct virtio=
_fs *fs)
 {
-=09const struct cpumask *mask, *masks;
-=09unsigned int q, cpu, nr_masks;
+=09const struct cpumask *mask, *constraint;
+=09unsigned int q, idx, cpu, nr_masks;
+=09unsigned long *active_vqs;
+=09struct cpumask *masks;
+=09cpumask_var_t mapped;
+
+=09active_vqs =3D bitmap_zalloc(fs->num_request_queues, GFP_KERNEL);
+=09if (!active_vqs)
+=09=09goto fallback;
+
+=09if (!zalloc_cpumask_var(&mapped, GFP_KERNEL))
+=09=09goto free_active_vqs;
+
+=09if (housekeeping_enabled(HK_TYPE_MANAGED_IRQ))
+=09=09constraint =3D housekeeping_cpumask(HK_TYPE_MANAGED_IRQ);
+=09else
+=09=09constraint =3D cpu_possible_mask;
=20
 =09/* First attempt to map using existing transport layer affinities
 =09 * e.g. PCIe MSI-X
 =09 */
 =09if (!vdev->config->get_vq_affinity)
-=09=09goto fallback;
+=09=09goto map_software;
=20
 =09for (q =3D 0; q < fs->num_request_queues; q++) {
 =09=09mask =3D vdev->config->get_vq_affinity(vdev, VQ_REQUEST + q);
 =09=09if (!mask)
-=09=09=09goto fallback;
+=09=09=09goto map_software;
=20
-=09=09for_each_cpu(cpu, mask)
-=09=09=09fs->mq_map[cpu] =3D q + VQ_REQUEST;
+=09=09for_each_cpu_and(cpu, mask, constraint) {
+=09=09=09fs->mq_map[cpu] =3D VQ_REQUEST + q;
+=09=09=09cpumask_set_cpu(cpu, mapped);
+=09=09}
 =09}
=20
-=09return;
-fallback:
-=09/* Attempt to map evenly in groups over the CPUs */
-=09masks =3D group_cpus_evenly(fs->num_request_queues, &nr_masks);
-=09/* If even this fails we default to all CPUs use first request queue */
-=09if (!masks) {
-=09=09for_each_possible_cpu(cpu)
-=09=09=09fs->mq_map[cpu] =3D VQ_REQUEST;
-=09=09return;
-=09}
+=09for_each_cpu_and(cpu, mapped, cpu_online_mask)
+=09=09__set_bit(fs->mq_map[cpu] - VQ_REQUEST, active_vqs);
=20
-=09for (q =3D 0; q < fs->num_request_queues; q++) {
-=09=09for_each_cpu(cpu, &masks[q % nr_masks])
-=09=09=09fs->mq_map[cpu] =3D q + VQ_REQUEST;
+=09goto map_unassigned;
+
+map_software:
+=09cpumask_clear(mapped);
+=09masks =3D group_mask_cpus_evenly(fs->num_request_queues, constraint,
+=09=09=09=09       &nr_masks);
+=09if (!masks)
+=09=09goto free_mapped;
+
+=09for (idx =3D 0; idx < nr_masks; idx++) {
+=09=09q =3D fs->num_request_queues - 1 -
+=09=09    ((fs->num_request_queues - 1 - idx) % nr_masks);
+
+=09=09for_each_cpu(cpu, &masks[idx]) {
+=09=09=09fs->mq_map[cpu] =3D VQ_REQUEST + q;
+=09=09=09cpumask_set_cpu(cpu, mapped);
+=09=09=09if (cpu_online(cpu))
+=09=09=09=09__set_bit(q, active_vqs);
+=09=09}
 =09}
 =09kfree(masks);
+
+map_unassigned:
+=09if (bitmap_empty(active_vqs, fs->num_request_queues))
+=09=09goto free_mapped;
+
+=09q =3D find_first_bit(active_vqs, fs->num_request_queues);
+=09for_each_cpu_andnot(cpu, cpu_possible_mask, mapped) {
+=09=09fs->mq_map[cpu] =3D VQ_REQUEST + q;
+=09=09q =3D find_next_bit_wrap(active_vqs, fs->num_request_queues,
+=09=09=09=09       q + 1);
+=09}
+
+=09free_cpumask_var(mapped);
+=09bitmap_free(active_vqs);
+=09return;
+
+free_mapped:
+=09free_cpumask_var(mapped);
+free_active_vqs:
+=09bitmap_free(active_vqs);
+fallback:
+=09/* If even this fails we default to all CPUs use first request queue */
+=09for_each_possible_cpu(cpu)
+=09=09fs->mq_map[cpu] =3D VQ_REQUEST;
 }
=20
 /* Virtqueue interrupt handler */
@@ -1000,7 +1050,7 @@ static int virtio_fs_setup_vqs(struct virtio_device *=
vdev,
 =09 * the multi-queue mapping and interrupt affinities
 =09 */
 =09struct irq_affinity desc =3D { .pre_vectors =3D VQ_REQUEST };
-=09unsigned int i;
+=09unsigned int i, max_queues;
 =09int ret =3D 0;
=20
 =09virtio_cread_le(vdev, struct virtio_fs_config, num_request_queues,
@@ -1008,9 +1058,12 @@ static int virtio_fs_setup_vqs(struct virtio_device =
*vdev,
 =09if (fs->num_request_queues =3D=3D 0)
 =09=09return -EINVAL;
=20
-=09/* Truncate nr of request queues to nr_cpu_id */
-=09fs->num_request_queues =3D min_t(unsigned int, fs->num_request_queues,
-=09=09=09=09=09nr_cpu_ids);
+=09if (housekeeping_enabled(HK_TYPE_MANAGED_IRQ))
+=09=09max_queues =3D cpumask_weight(housekeeping_cpumask(HK_TYPE_MANAGED_I=
RQ));
+=09else
+=09=09max_queues =3D num_possible_cpus();
+
+=09fs->num_request_queues =3D min(fs->num_request_queues, max_queues);
 =09fs->nvqs =3D VQ_REQUEST + fs->num_request_queues;
 =09fs->vqs =3D kzalloc_objs(fs->vqs[VQ_HIPRIO], fs->nvqs);
 =09if (!fs->vqs)
--=20
2.55.0

