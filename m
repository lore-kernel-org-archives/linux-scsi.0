Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007204;
	b=z6jTTfroMPRW/XSHlouv7T7QwqeJt3Ef6y8FTBFXWnvXoZvTo2IuBXJHdt39/F/VLK1x
	 o3lS7/AV50vXgbTzcOJZzWiWs3uka9cDC5yPCY8AYd5tGxU2oyZvCQr+uzRTAbcFDmFK9
	 g73Cu07i0DBt4E0k8BA5cQN4WQ4uMcvH16mOjhnjl5+uyukq+g1YVSBn9MnFCsna/sYKr
	 B9QbLGQoiLCBbzRM6R+wcY8g8zVawaE9YXl+Iv604CC0SA7PSXIL40zaHrA73D+oTEIfv
	 R9tUKYFAPe9KCrYZCNCpqvHziLP1EgXdB7JxYL7fthyeb1DydgmA/tEN9z29edRXjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007204;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MIME-Autoconverted;
	bh=OTv44gWY0C6fC7m5MBWDSMHZT3PNenk6nVSAD+dpQt4=;
	b=gU3FFXYxRz4trqMmdEitM/2vfVLl2dD1wl3keVw61kAj+nglAVfTnBpQKAn6Us9WqqT8
	 Rq7OtiuJoPz8dEi6G1pifFiYxEPgzNXNSd6qpk1S5LIEekddSpq5NfY157bwVKzHypTr1
	 1kaccM7nvhuNbedpFXzJzrD0cMqCA/YDnDZYGK4YjHR/6BdchL/RYZVmsRPVZNjxmXn3t
	 Yqb6k/HazHEqErM/dumlPKTp6NCQhpzsUoTg2qtdd8h4Z+6Cp7kRnsCTFfOtyxUetcEhY
	 SOo/zCZ647gZYvdW394bs8c2SG/ac8s6ICa5Hh3hkqfmT5TMdM8D9w62D2AyJaZPO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=1DoYybgq;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=EY1Lz4im;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF7C606A330
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 02:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF7C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=1DoYybgq;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=EY1Lz4im
DKIM-Signature: a=rsa-sha256; b=1DoYybgqPWyGJEgBcGDPDF5PwRyuuDzBpHxeFgGqAuuyD3rP3TVWJslLBF50kjKPUheZXK4wJ+xytxo7oUDMTDVzAsIAoRgk/adYpzGolf26dJTtCNnW3AxHWs9KkPJjNg5p2VpQEI9DSIxjIkZjkAL2RDdoMtaFLcmwe4vSxxovhFs0rpPfYq4hBlR3CWn43yAC1DR1c3a0sz9yYUmQk3dtuPN7OkBU6IrZcA1y0Y1e+9mHCq9fjK4ZyHleNbtiMe/03Hsbwn2/6Q+ttX8Zw5ZKxizXPqrMctT5XVC4sSygbeJywMJh2BaMAyNoi1F28hoBvCYb5k1cEf0vUDxUaQ==; s=purelymail3; d=atomlin.com; v=1; bh=vtsw4mJ/x965YgYMo3C7qZ7q5ei0iWWTlrjoR1T6naY=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=EY1Lz4imYM0cJUCA0cdxGngSysH9TNiyHda5eMO5Ot0cSMYJGW91jaM37MRJ8mJQ0k4FxBPPho1tpGdj7yyV0Vahco+sPHvz6inno9DhyVNlsJ+qrB6Aj43CoO7MXfn4MPxIBt27heIyklm/xZRyXjknEBVerDqwH0jm5zNg9mnyU6N7QMHI/2zdyLkKHtFXme8wi5Knp/IFyeRJBtvKskja8R21BGu5m9GFFqCIU2nr064wy9BCsC4JKojpj2n9PPCQAsyg0kynEpeKFRgWR6JHXTIYmLk82jmq0Bk0Xa5JQQyRYhXcnLXKtSYHI2Yara2eX91PfAGJJKDlAXiqMQ==; s=purelymail3; d=purelymail.com; v=1; bh=vtsw4mJ/x965YgYMo3C7qZ7q5ei0iWWTlrjoR1T6naY=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-scsi@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 187923064;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 02:52:17 +0000 (UTC)
Date: Sun, 29 Nov 2026 21:52:16 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Frederic Weisbecker <frederic@kernel.org>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, bigeasy@linutronix.de, gmaglione@redhat.com, 
	vgoyal@redhat.com, stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, 
	eperezma@redhat.com, tom.leiming@gmail.com, ionut.nechita@windriver.com, 
	corbet@lwn.net, vincent.guittot@linaro.org, mingo@redhat.com, 
	peterz@infradead.org, radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, 
	sean@ashe.io, chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, 
	nick.lange@gmail.com, marco.crivellari@suse.com, rishil1999@outlook.com, 
	linux-doc@vger.kernel.org, linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, fuse-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
Message-ID: <cwley3vulqpkw6fkukv3dgxs7dhhfzfcorsn4mcf5csygksde4@6ns64rongjge>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <awykFNkhWy57QU3Y@pavilion.home>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <awykFNkhWy57QU3Y@pavilion.home>
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

On Sun, Nov 29, 2026 at 11:15:48PM +0100, Frederic Weisbecker wrote:
> Le Sat, Nov 28, 2026 at 11:54:24PM -0500, Aaron Tomlin a =C3=A9crit :
> > Hi Thomas, Jens, Sebastian, Frederic,
> >=20
> > This is version 17 of the series enabling multiqueue devices and manage=
d
> > interrupts to adhere to CPU isolation constraints. The series has been
> > rebased on v7.4-rc1-3893-g946d9ed1aa02.
> >=20
> > Background and Problem
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > Modern multiqueue storage controllers (e.g. NVMe devices) typically
> > allocate one hardware queue and interrupt vector per possible CPU. When
> > CPU isolation is requested via "isolcpus=3Dmanaged_irq", vector spreadi=
ng in
> > irq_create_affinity_masks() still distributes vectors across all possib=
le
> > CPUs, relying on irq_do_set_affinity() to strip isolated CPUs afterward=
s.
> > However, that filtering only works when a vector's affinity mask contai=
ns
> > both housekeeping and isolated CPUs. When per-CPU queues are allocated,
> > isolated CPUs receive dedicated vectors whose masks contain no housekee=
ping
> > CPUs; irq_do_set_affinity() then falls back to the unfiltered mask, lea=
ving
> > completion interrupts for I/O submitted on isolated CPUs targeted direc=
tly
> > at those isolated cores.
> >=20
> > Proposed solution and architecture
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >=20
> > Rather than introducing a separate "isolcpus=3D" sub-parameter as explo=
red in
> > earlier iterations, this series fixes "isolcpus=3Dmanaged_irq"
> > (HK_TYPE_MANAGED_IRQ) directly in place across the CPU grouping library=
,
> > generic IRQ affinity allocator, block layer, and virtio-fs:
> >=20
> >         1.  Bounded topological CPU grouping
> >=20
> >             lib/group_cpus introduces group_mask_cpus_evenly(), a bound=
ed
> >             counterpart to group_cpus_evenly() that confines NUMA and C=
PU
> >             locality grouping strictly to a caller-supplied cpumask whi=
le
> >             preserving two-stage (present-first, non-present second)
> >             spreading for CPU hotplug safety.
> >=20
> >         2.  Managed and reserved IRQ affinity confinement
> >=20
> >             The genirq/affinity subsystem queries
> >             housekeeping_cpumask(HK_TYPE_MANAGED_IRQ) directly and pass=
es
> >             it to group_mask_cpus_evenly(), restricting managed interru=
pt
> >             vector calculation and distribution exclusively to housekee=
ping
> >             CPUs. Unmanaged pre and post vectors (e.g. NVMe admin or de=
vice
> >             configuration queues) are also confined to housekeeping CPU=
s by
> >             default via irq_set_reserved_mask(), while remaining unmana=
ged
> >             so user space can adjust their affinity after probe.
> >=20
> >         3.  Block layer and virtio-fs queue mapping
> >=20
> >             Both blk-mq and virtio-fs bound their queue counts to the
> >             HK_TYPE_MANAGED_IRQ housekeeping CPU mask and map housekeep=
ing
> >             CPUs to hardware/request queues first. Any remaining possib=
le
> >             CPUs (including isolated CPUs) are then distributed evenly
> >             across the active housekeeping-backed queues, allowing task=
s on
> >             isolated CPUs to submit I/O while completion interrupts fir=
e
> >             exclusively on housekeeping cores.
> >=20
> >         4.  CPU hotplug protection
> >=20
> >             To prevent I/O stalls, the block layer rejects hotplug requ=
ests
> >             that attempt to offline the last online housekeeping CPU
> >             serving a hardware context (hctx) while any isolated CPU ma=
pped
> >             to that hctx remains online (with system suspend and
> >             hibernation exempted via cpuhp_tasks_frozen).
> >=20
> > Please let me know your thoughts.
>=20
> I don't get all the details but I like the idea. Also I like that
> this is enhancing managed_irq instead of introducing yet another flag.
>=20
> Acked-by: Frederic Weisbecker <frederic@kernel.org>
>=20
> Thanks!

Hi Frederic,

Thank you.

Please note that the next iteration will include a few localised
corner-case fixes in blk-mq and genirq (i.e. patches 5, 6, 8, and 10)
caught by Sashiko AI review, with no changes to the overall
isolcpus=3Dmanaged_irq design.

Kind regards,
--=20
Aaron Tomlin
