Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916991;
	b=CGht44+JVv3XiFe/Hnm53pBGNyDicDgl5tl468cYGHfuXubjkhDicCum9bcJk7QgYk+O
	 Ofy7W6BJsa34PE84xCrLtjv8JXT3CkaJdjL3lvr5zKGjkUaXFTm74SQJgYdDzFSPlaxQd
	 VVJbgKJIMKdrC4x3KS8G/EjjHDB/jwWgYBiEk2E87J1wjtZt7tvVM/T0F2Oj0vnno8ZhL
	 hQ43BvvQiGzMZyY7PXWtqFsKpHan5bnDiG+dVvDSzJaRipz/IAGTMB2ObJAphtRXeFjO1
	 SdJ/azTjrIJ4O5eXwgctLL1TKMTMIW56t+XwsWKA5Lbnt/8xgiUNIMlV28xLdugyndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qWqKagP54xnIJ0KrsIGzzkw8gf5twY5+8YHRbX1X3TE=;
	b=0Z5yHnrBEoR5UxUBZDrPj7zQMJRlYN2dEeHNa/3LInThBfFtOUaePW90LT0PU/71pFFX
	 7ySlSLeFSozTH0t0LOiu/3b8SgxxpzDqDrSEC/dTfM/ToSjJrlz7xUJlM3k4ZYsaSI+vq
	 SvGa/NwDMjTL/gRwughOmeGHnYKivpLuuGRXB3JlltGlOM1Mlk/IISnNnjrTc/gf4wHeT
	 43ARsItcWaC/Uu6hfz68sRRI+AHyv+m+RTDfvjDUGGYTEoVNcxMnnAfZ6j2ik8w+14GMv
	 tUa3JwP0n+myg8alKrlwcbPwqQ/15jIKGZDxPPoW0VARH34BeRoHq4Vg53PAyT8EUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZWbJ2ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DE0606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZWbJ2ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0DE1F00A04;
	Thu, 10 Dec 2026 15:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916991;
	bh=qWqKagP54xnIJ0KrsIGzzkw8gf5twY5+8YHRbX1X3TE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IZWbJ2irBjJFxdCu273joEbpL2bI+9SmdyEsAAhyhuZ39+EhIBibSbf1kffreg4Zw
	 UUP6bFy9PI/gh/I/Jk2cjnkuBTMeFNzCoWT0XWJq/g0YfKfo3+kosmbJphzXgW68aG
	 i/fyr5mXE6ZmhBNHKvs/933lY1aUOm8gQkLYjJwj/Ots8rYK5ba4kfYMBoSXoedpKY
	 VrrtoAhPwk5ukZEZoJi/6sxNiaap51P7sELH70FdypTA9NJWac/po40qe6zHOW8yUO
	 HaKUW2u6Iqv5CW5Xv40zgda9RltbTxtLuBTQX/nBtEpbteMpd1mxMzf/VyXG2Kz3FS
	 SxtDhVOGa6JZA==
Message-ID: <sashiko-outbox-261479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/12] scsi: qla2xxx: Hold SF_SCANNING until fabric scan
 ends
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-7-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-7-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:36:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: qla2xxx: offline return in qla_fab_async_scan() strands
  SF_SCANNING
- [High] scsi: qla2xxx: rejecting scan in qla_fab_async_scan() causes
  resync storm
- [Low] scsi: qla2xxx: Fixes trailer cites unknown SHA 30969c4b95bf
--

commit 0589f6dba715f65544a8d5775fa8ade526b6ebf8
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Hold SF_SCANNING until fabric scan ends
>
> qla_async_scan_sp_done() cleared SF_SCANNING before posting the next
> scan step. A new qla_fab_scan_start() could then reset vha->scan and
> zero scan.l while the first scan still posted SCAN_CMD or
> SCAN_FINISH. done_free_sp also cleared the flag when a second start
> was rejected, dropping the in-flight scan's claim.
>
> Keep SF_SCANNING set from the initial claim until
> qla_fab_scan_finish() or this scan's own abort. A start that finds a
> scan already active returns without touching the flag. A continuation
> whose scan is gone frees its SRB without clearing a flag another scan
> may have claimed.
>
> Cc: stable@vger.kernel.org
> Fixes: 30969c4b95bf ("scsi: qla2xxx: Fix scan state machine race and IRQ-=
unsafe sp_unmap")
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
The Fixes: tag references 30969c4b95bf ("scsi: qla2xxx: Fix scan state
machine race and IRQ-unsafe sp_unmap"), which cannot be resolved in the
repository; that subject is commit 8eca023592e8 ("scsi: qla2xxx: Fix scan
state machine race and IRQ-unsafe sp_unmap").

Neither bug fixed here was introduced by that commit, though: clearing
SF_SCANNING before posting the next scan step came from beafd6924614
("scsi: qla2xxx: Reduce fabric scan duplicate code"), and clearing it via
done_free_sp on a rejected scan start came from 7adbd2b78090 ("scsi:
qla2xxx: Free sp in error path to fix system crash").

> diff --git a/drivers/scsi/qla2xxx/qla_gs.c b/drivers/scsi/qla2xxx/qla_gs.c
> index 160786e4d404b..4616d84d849d7 100644
> --- a/drivers/scsi/qla2xxx/qla_gs.c
> +++ b/drivers/scsi/qla2xxx/qla_gs.c
> @@ -3577,7 +3577,6 @@ static void qla_async_scan_sp_done(srb_t *sp, int r=
es)
> =20
>  	spin_lock_irqsave(&vha->work_lock, flags);
>  	step =3D vha->scan.step;
> -	vha->scan.scan_flags &=3D ~SF_SCANNING;
>  	spin_unlock_irqrestore(&vha->work_lock, flags);
> =20
>  	switch (step) {

[Severity: High]
Can keeping SF_SCANNING set across QLA_EVT_SCAN_CMD strand the flag if
the adapter goes briefly offline?

CPU0 (hardirq / kworker)          CPU1 (dpc_thread)
qla_async_scan_sp_done()
  post QLA_EVT_SCAN_CMD
  /* SF_SCANNING stays set */
                                  qla2x00_abort_isp_cleanup()
                                    vha->flags.online =3D 0;
qla2x00_do_work()
  qla_fab_async_scan(vha, sp)
    if (!vha->flags.online)
      return rval;  <-- SF_SCANNING stranded, sp leaked
                                  qla2x00_abort_isp()
                                    vha->flags.online =3D 1;

Because sp already completed out of outstanding_cmds[],
qla2x00_abort_all_cmds() does not abort it, and qla2x00_iocb_work_fn()
only checks UNLOADING.  Once qla2x00_abort_isp() brings the adapter back
online, SF_SCANNING never clears.

Future fabric scans then fail forever, and qla2x00_remove_one() ->
qla2x00_wait_for_hba_ready() hangs forever on SF_SCANNING because
UNLOADING is not set until afterwards.  Leaking sp also leaks its DMA
buffers and vha->vref_count, hanging vport deletion.

Should the !vha->flags.online check jump to done_free_sp when sp is
non-NULL, or run after the SF_SCANNING check?

[ ... ]

> @@ -3635,15 +3638,25 @@ int qla_fab_async_scan(scsi_qla_host_t *vha, srb_=
t *sp)
> =20
>  	spin_lock_irqsave(&vha->work_lock, flags);
>  	if (vha->scan.scan_flags & SF_SCANNING) {
> +		if (!sp) {
> +			spin_unlock_irqrestore(&vha->work_lock, flags);
> +			ql_dbg(ql_dbg_disc + ql_dbg_verbose, vha, 0x2012,
> +			       "%s: scan active for sp:%p\n", __func__, sp);
> +			return rval;
> +		}
> +	} else if (!sp) {

[Severity: High]
Does rejecting a concurrent scan start here without clearing SF_SCANNING
trigger a 256-iteration resync storm in qla2x00_loop_resync()?

When an RSCN triggers a resync while SF_SCANNING is held,
qla_fab_scan_start() re-sets LOOP_RESYNC_NEEDED on QLA_FUNCTION_FAILED.
qla2x00_configure_loop() then restores LOCAL_LOOP_UPDATE and RSCN_UPDATE
and skips LOOP_READY, looping straight back into qla2x00_configure_fabric().

Each of the 256 iterations sends a MK_SYNC_ALL marker IOCB and several
synchronous mailbox commands, monopolizing ha->dpc_thread and starving
other mailbox users across the port and its NPIV vports.  If SF_SCANNING
is still set afterwards, qla2x00_timer() repeats the burst every second.

Each rejected retry in qla2x00_configure_fabric() also overwrites
vha->scan.rscn_gen_end before calling qla_fab_scan_start(), causing
qla_ok_to_clear_rscn() in the active scan's qla_fab_scan_finish() to
clear fcport->scan_needed for mid-scan RSCNs based on stale scan data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D6
