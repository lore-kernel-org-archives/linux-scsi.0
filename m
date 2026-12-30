Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660571;
	b=HacNhbEcPCtP7/fGhm3oCNftk23+JGvYSYgniR6dojmJv6ttSjc1sYG7HYi4baNJILcr
	 ugTaNTzrhWgQPgSbBHywWQT9vXXBazw89KG548TLbT5fRu73KOFluw0WFl+pZG+z0pfU5
	 8oAPUJc/ytApqNGgshRX3gtilQa0+GURXcjW4Uc54ofV1ZqyXB1lYhEq+jcXDyp2JD2zo
	 +qmfK6IOUBFyjphSV4T9Kahc0Pn1gqLt8gzKobn+kU7aRCFGVLTYg+nVQk3CSJnbRHOZO
	 cPtWx66KwttuHUq/4Bu1lxuDaJfpHbB0y1bdm1tUJkT+qxuYP06x1uC2uYELDx6mI3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3sS92YDiB18FcaK8yAPspR+a0Bk1+KiZZki8y9/LxF0=;
	b=W8G6bC/Mm0BIsO4gOLBpbMbAF5/XHqtxLNh7fW+yvCMBGFSMyoBNtvGDPoEzNmiI9eEA
	 pi9rMRJQ75aYo2poaNnL9VXIODLLrGYFweNVoZ0ZKLlFGcWvPVbJE6/gaKeAhg848ai6T
	 IjJHRHpRYAMa/EOFHCK+odm4F1j29iNiCbGcb2bv0Dw5ehUNsgG+Sltg/7bQ+Y55071gv
	 1KpCKwbYt77WReE3Auq/4pU9ueG3nS+i6VFuZuN0pff+uJ9GDLCGjrDmVQxBwWrPBSMj3
	 ISWNXRknJFKi+TwVRp1BQd9NvX/2s4XWJzCjgIAOGtnOuElkzxhoqmBM0yFbHjscnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmWUwTAg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A47606A31F;
	Wed, 30 Dec 2026 19:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmWUwTAg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972F41F000DA;
	Wed, 30 Dec 2026 19:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660571;
	bh=3sS92YDiB18FcaK8yAPspR+a0Bk1+KiZZki8y9/LxF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UmWUwTAgd0BNWNcwl7Haf/PCBdp/xf4vs00dvZRrF0m/c6/ulO2tG+Yp7Zlik7jGx
	 gWdm6lFs9MNvSYLERVJ+8yFYMouzYwceyIKGkY4OJ3ebd8vKiGj6vSDpevg2luhNrj
	 srV679X0OBOzmOb24W7r75X1XnOPcfSX/fFSdlgoC8iki4zD2PTw0mWFROWyJvWyrn
	 ClTeonbtGOaRQd1jzsFp1tR+BeO9sNNRBPL4Mbfl3UHXRFcoAFqW3LNC9ryLRr8I16
	 H+QnTCKQZL299xl4WFD8MF5PynvfJ4LX3RPcTGrk5YmlD3gnZx8BiytmnVOR4A8Zie
	 d7J19USahFx8w==
Message-ID: <sashiko-outbox-293259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: multipath: default I/O policy to queue-depth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xose Vazquez Perez" <xose.vazquez@gmail.com>
Cc: "John Garry" <john.garry@linux.dev>, "Guixin Liu" <kanie@linux.alibaba.com>, "Daniel
 Wagner" <wagi@monom.org>, "Hannes Reinecke" <hare@suse.de>, "Martin Wilck" <mwilck@suse.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>, "Laurence Oberman" <loberman@redhat.com>, "Christophe
 Varoqui" <christophe.varoqui@opensvc.com>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin
 K. Petersen" <mkp@kernel.org>, SCSI-ML <linux-scsi@vger.kernel.org>, DM_DEVEL-ML <dm-devel@lists.linux.dev>
In-Reply-To: <20261230194502.365389-1-xose.vazquez@gmail.com>
References: <20261230194502.365389-1-xose.vazquez@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 19:56:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: default queue-depth policy routes I/O to ALUA
  Active/Non-Optimized paths
- [Medium] scsi: default queue-depth triggers shost->mpath_nr_active
  false sharing
- [Medium] scsi: default queue-depth drops NUMA locality and fails
  per-HBA balancing
--

commit 5fa978179436057cea9ee14a7f9ea6901989a6da
Author: Xose Vazquez Perez <xose.vazquez@gmail.com>

scsi: multipath: default I/O policy to queue-depth

This commit changes the default SCSI multipath I/O policy module parameter
from numa to queue-depth and updates its parameter description.

> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
> index 58b0be88a9526..dd84a8429ae00 100644
> --- a/drivers/scsi/scsi_multipath.c
> +++ b/drivers/scsi/scsi_multipath.c
> @@ -61,7 +61,7 @@ static const struct kernel_param_ops multipath_param_op=
s =3D {
>  module_param_cb(multipath, &multipath_param_ops, &scsi_multipath, 0444);
>  MODULE_PARM_DESC(multipath, "turn on native multipath support, options: =
on, off, always");
> =20
> -static enum mpath_iopolicy_e iopolicy =3D MPATH_IOPOLICY_NUMA;
> +static enum mpath_iopolicy_e iopolicy =3D MPATH_IOPOLICY_QD;

[Severity: High]
Does switching the default to queue-depth route steady-state I/O onto ALUA
Active/Non-Optimized paths?

scsi_multipath_sdev_init() hardcodes mpath_device->access_state to
MPATH_STATE_OPTIMIZED and never syncs it from sdev->access_state, while
scsi_mpath_is_disabled() allows both SCSI_ACCESS_STATE_OPTIMAL and
SCSI_ACCESS_STATE_ACTIVE paths.

Unlike mpath_numa_path(), mpath_queue_depth_path() switches only on
mpath_device->access_state instead of calling mpath_path_is_optimized().
Once an Active/Optimized path has one in-flight request, an idle
Active/Non-Optimized path has depth 0 and is immediately selected.

On asymmetric ALUA arrays this sprays steady-state I/O onto non-optimized
controller paths, adding inter-controller forwarding latency.  Wiring up
mpath_device->access_state or checking mpath_path_is_optimized() in
mpath_queue_depth_path() would avoid this.

[Severity: Medium]
Will making queue-depth the default introduce hot-path atomic contention and
false sharing on shost->mpath_nr_active?

Under MPATH_IOPOLICY_NUMA, mpath_numa_path() does a lockless SRCU read of
current_path[node].  With MPATH_IOPOLICY_QD, every bio walks dev_list and
each I/O runs atomic_inc() in scsi_mpath_start_request() and
atomic_dec_if_positive() in scsi_mpath_end_request() on the host counter.

In struct Scsi_Host, mpath_nr_active is unpadded between shost->dma_dev
(read in scsi_dma_map()/scsi_dma_unmap()) and shost->hostdata[] (read on
every lpfc_queuecommand()).  On multi-core HBAs this causes cacheline false
sharing with read-mostly host state, degrading IOPS and tail latency.

[Severity: Medium]
Can queue-depth balance across multiple target ports behind a single
Scsi_Host, or preserve NUMA locality on multi-socket systems?

sd_mpath_add_disk() points nr_active at &sdp->host->mpath_nr_active, so all
target-port paths behind one HBA share the same depth.  Since
mpath_queue_depth_path() uses strict depth < min_depth_opt, later paths on
that Scsi_Host are never picked and I/O stays on the first target port.

In addition, mpath_queue_depth_path() ignores mpath_device->numa_node and
returns the first idle path in dev_list, which funnels low-QD I/O from all
sockets to one HBA and sends higher-QD I/O to remote-socket HBAs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230194502.3653=
89-1-xose.vazquez@gmail.com?part=3D1
