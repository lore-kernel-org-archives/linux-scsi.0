Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203921;
	b=MIElkenv4Ohoxc0mIgbAfeN984KwxchYW9JfcCSs+AdHbzgfBXIjuoIx9VB5aLYK5ZNp
	 vTN+t2bt9kRm4cfgX/PU4OK41c9EkidEREWHT5yhlgNWQFOxgUgolukzds6QbKu8pFlJ9
	 8G4HQZOBz6TK+GK6Ls5QDSDlT0cWeFcdP/1dWlksih6Y2o0ONBUh7Nw5OI2P8cYvgQ8Rn
	 tjvMrovqwknc72NjdonTHmQOGtdbrBBXImLuoz3x7gX87wasQjgclmAPOFD8c3duJhjfI
	 Nm1o8voSerHKd6VD7VPbIpX5UbGz56jOWFZatHgfZCZdRlCZvA10wsEvHmSxN3fbA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=543rNrUzVxVD1x0RMo1PuG5tYsneMHDvNde6UeekygA=;
	b=TG1+sdNT3++29GYBeB1TZc1qjK84gF3pdcboEQgikBv9ghVFdqiPRc0r8ekGcRHRutD+
	 wivpmwxyJlk76klf0QvzZLC2qnXOMf/JnXMHT/tMCqffwWmV3f7jOA3bE/QegLET0Y88s
	 OqblCdGJ08cItEFsIgvAEWdUsU8Vx5J+Fo7I7UYXTfXxT7+9pmDZghb5P4yQ8Mt0m/wZZ
	 2/aTYV2kCp4yBw0CuLkuC/bkmYp+P1w1y0H/GFNgWva6XZ2CI91kNTkwtxct+SjPPJum1
	 Z4z/AnyqBZNEDP9Hl9dKASIECShbN0wYBkVQL2DdfXej1PfGQ9L36+s0qMm3bARfHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUOQSVHO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F95606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUOQSVHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A611F00936;
	Sun, 13 Dec 2026 23:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203921;
	bh=543rNrUzVxVD1x0RMo1PuG5tYsneMHDvNde6UeekygA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FUOQSVHOgRfsZubM5JPKBzYp7QkLbD+F2N7E/IpwVoZ0b+YJuyK4G90NdRZDyi+hq
	 d2LdZnovcq+5awJtA5PBuoZNuYjcDJEe3VyIvpbH82MVBiGH09Sd0ANurYtztP/IXC
	 4eG9cnKN/Q8NIQfc2vYnhF9KA0Q9RHsofIl4t/5xEVL/TnewDtM2jaIORi7+Fu6/+P
	 mObSBvv1S/Ju919Q9D20bupog5GYWWev186BYComl8Y8w2O6bZqXozIT3FryOg4PBR
	 Vi0jJRsiCFmN5a5J7VdonS16iyTicLe70zqpXF86YU9of3HHmVTDCwn5T8Ck1cNQUV
	 NrIeDLP1RLgNA==
Message-ID: <sashiko-outbox-267432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/16] lpfc: Prevent premature fabric controller node
 release in dev-loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-2-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-2-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:18:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lpfc: leak Fabric_Cntl_DID ndlp and stall lpfc_cleanup() on
  SCR/RDF error
--

commit 855341c77466a7f98ee81409bf5f44533ecc3660
Author: Nigel Kirkland <nkirkland2304@gmail.com>

lpfc: Prevent premature fabric controller node release in dev-loss

This commit removes the extra lpfc_nlp_put() call on SCR and RDF error
completions in lpfc_cmpl_els_disc_cmd().

> diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
> index 8d5bf2510d7a0..feaa0ee17c0bb 100644
> --- a/drivers/scsi/lpfc/lpfc_els.c
> +++ b/drivers/scsi/lpfc/lpfc_els.c
> @@ -3489,15 +3489,6 @@ lpfc_cmpl_els_disc_cmd(struct lpfc_hba *phba, stru=
ct lpfc_iocbq *cmdiocb,
>  		lpfc_printf_vlog(vport, KERN_WARNING, LOG_ELS | LOG_CGN_MGMT,
>  				 "4203 ELS cmd x%x error: x%x x%X\n", cmd,
>  				 ulp_status, ulp_word4);
> -
> -		/* In the case where the ELS cmd completes with an error and
> -		 * the node does not have RPI registered, the node is
> -		 * outstanding and should put its initial reference.
> -		 */
> -		if ((cmd =3D=3D ELS_CMD_SCR || cmd =3D=3D ELS_CMD_RDF) &&
> -		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
> -		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag))
> -			lpfc_nlp_put(ndlp);
>  		goto out;
>  	}

[Severity: Medium]
Can removing this lpfc_nlp_put() leak a newly created Fabric_Cntl_DID node
and stall lpfc_cleanup()?

When lpfc_issue_els_rdf() creates a Fabric_Cntl_DID node, it enqueues it in
NLP_STE_UNUSED_NODE without calling lpfc_reg_fab_ctrl_node().  If that RDF
completes with an error, lpfc_cmpl_els_disc_cmd() now only drops the IOCB
reference, leaving the initial kref held with no transport registration.

Commit 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Controller
ndlps") removed the Fabric_Cntl_DID NLP_STE_UNUSED_NODE cleanup from
lpfc_cleanup(), and lpfc_device_rm_unused_node() returns NLP_STE_FREED_NODE
without calling lpfc_nlp_put().

During teardown, the stranded node (and its SLI4 RPI index) is leaked on
vport->fc_nodes, stalling lpfc_cleanup() for ~30 seconds per affected vport
before logging "0233 Nodelist not empty".  Restoring the NLP_STE_UNUSED_NODE
cleanup in lpfc_cleanup() would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D1
