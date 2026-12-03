Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267862;
	b=m4Ue2kAscqMjbbC8n/VE4KV3XZFPvOr9DmaPYMrmiTRQgUtreZd8omnkm7BBBmoi23U/
	 rp5YyR0NRoSG7GipP8/21R7/XUkEuWFQSiquf7/xUlhorDOqPrax3iQmSa3YhGnsp1ni+
	 Us9LymZTt7QmAIqvTvn3SQkQ6WFYs03si7X+BbxgCJKetJb8vpl3IynDXn6BpbzxFm/G8
	 cnFpGf2Cmvb0WSiCGik+HBis1Q+U33ckZw4KSoFIYBFymVt6T1VgJ5Rl9OL06axTkU74O
	 JykkL3PRyYtD2QUAORxH2uG+pl6nR/SOkOtgZ8F/4NufQCKMVKlrhNYL8XSPwtIXTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gVNoKX+2bAQmHSZCBBTwe7fLHBuvPWla2Kx3SOKo1Dc=;
	b=pGSGlP523avFUGvS6sZuv8xWMf7sEUSHBUZoXf4W5Zgfe7519o5FV+YdZpHyexy7/F3Z
	 ndZTEvF/0albQoxX2oTFwys/mjVD+hFw2wms3XNQXQoQXFKJ6OL1FJnkiuD32nhKt5Edc
	 iLvPwEpFgSM1aDK2Mir/JtAGbj4ytXSxZ3A4wdYzZh1MSrqFz2+9hHXHzmU+xU8Czoodc
	 SCH5OIMWoH8NGydvT77HbHpLCmLqU4lX/9Uk6O3oPy+6t3jqPrgqH+JjFYGGAeaM/6nhw
	 v5Z20/SZ4rAiC4PrwiOtbwTy66/UBEL//rwMIkXdSXP+5F+RLBYdmyTQn+0Sl+sFq3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFj9yAGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383C0606A322
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 03:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFj9yAGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8A81F000C1;
	Thu,  3 Dec 2026 03:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267862;
	bh=gVNoKX+2bAQmHSZCBBTwe7fLHBuvPWla2Kx3SOKo1Dc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZFj9yAGjpVlvEUbzchugP+UYjfJlH3CRtSzLG7NQQL7FUeUhLoY8odlrQuEniwHyl
	 9SwXl7GGyj09OO8PR5ByvGKVEH0THZ4/BcW/lYxIHxheDiyEbFhfJctBhvcEn3HMmD
	 rPKEkgENs9CW2zdDmsqPFB9n8lxwTaY9NorAEphpJZa3lx5EHSZYB/0yHusopVLbVc
	 CTsAClj2qEqvm2EutHFiwiMS6fbKjB4MFc5q7rP2625Fopemifn+9NvsjzNrBdDD3s
	 Vz0XLrOdR/VipQf+8DAoiILehbJ45dkeqpLMCw/b70aC7nJMQdhs3GPrwwWjFPbd2Q
	 GoG6brpJMtjUA==
Message-ID: <sashiko-outbox-247073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 01/13] scsi: core: Add dma_boundary_page for
 page-size DMA boundaries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261202031647.1690622-2-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
 <20261202031647.1690622-2-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:17:41 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: undeclared PAGE_SIZE_MIN/MAX and PAGE_SHIFT_MIN/MAX break
  build
- [Medium] scsi: uas and tcm_loop not converted to dma_boundary_page
--

commit 2dbf3d01cd25f3d099e02178bfbeccd9315ec05b
Author: Eric Curtin <eric.curtin@docker.com>

scsi: core: Add dma_boundary_page for page-size DMA boundaries

This commit adds a dma_boundary_page flag to struct scsi_host_template so
drivers can request a PAGE_SIZE - 1 DMA boundary without using PAGE_SIZE in
static initializers, and updates several SCSI drivers to avoid compile-time
PAGE_SIZE and PAGE_SHIFT assumptions.

> Add a dma_boundary_page flag to struct scsi_host_template. When set,
> scsi_host_alloc() uses PAGE_SIZE - 1 as the DMA boundary, taking
> precedence over .dma_boundary. Convert the drivers that used PAGE_SIZE -
> 1 (aha152x, cxgb3i, cxgb4i, dc395x, dmx3191d, fdomain, g_NCR5380,
> iscsi_tcp, mvumi, nsp32, nsp_cs, qlogic_stub, qlogicfas, stex and uas)
> to use the flag.

[Severity: Medium]
The commit message lists uas as converted, but uas_host_template in
drivers/usb/storage/uas.c still sets .dma_boundary =3D PAGE_SIZE - 1 (as do=
es
tcm_loop_driver_template in drivers/target/loopback/tcm_loop.c).  Should
both templates be converted to .dma_boundary_page =3D 1 as well so they bui=
ld
when PAGE_SIZE is not a compile-time constant?

[ ... ]

> diff --git a/drivers/scsi/ncr53c8xx.c b/drivers/scsi/ncr53c8xx.c
> index 5369ca3fe4fd3..dc010e65fe736 100644
> --- a/drivers/scsi/ncr53c8xx.c
> +++ b/drivers/scsi/ncr53c8xx.c
> @@ -184,7 +184,7 @@ static inline struct list_head *ncr_list_pop(struct l=
ist_head *head)
>  */
> =20
>  #define MEMO_SHIFT	4	/* 16 bytes minimum memory chunk */
> -#if PAGE_SIZE >=3D 8192
> +#if PAGE_SIZE_MIN >=3D 8192
>  #define MEMO_PAGE_ORDER	0	/* 1 PAGE  maximum */
>  #else
>  #define MEMO_PAGE_ORDER	1	/* 2 PAGES maximum */
> @@ -221,7 +221,7 @@ typedef struct m_pool {		/* Memory pool of a given ki=
nd */
>  	int nump;
>  	m_vtob_s *(vtob[VTOB_HASH_SIZE]);
>  	struct m_pool *next;
> -	struct m_link h[PAGE_SHIFT-MEMO_SHIFT+MEMO_PAGE_ORDER+1];
> +	struct m_link h[PAGE_SHIFT_MAX-MEMO_SHIFT+MEMO_PAGE_ORDER+1];
>  } m_pool_s;
> =20
>  static void *___m_alloc(m_pool_s *mp, int size)

[ ... ]

> diff --git a/drivers/scsi/sym53c8xx_2/sym_hipd.h b/drivers/scsi/sym53c8xx=
_2/sym_hipd.h
> index aa365e8ba66fc..4f17d91215cbf 100644
> --- a/drivers/scsi/sym53c8xx_2/sym_hipd.h
> +++ b/drivers/scsi/sym53c8xx_2/sym_hipd.h
> @@ -142,6 +142,8 @@
> =20
>  #define SYM_MEM_PAGE_ORDER 0	/* 1 PAGE  maximum */
>  #define SYM_MEM_CLUSTER_SHIFT	(PAGE_SHIFT+SYM_MEM_PAGE_ORDER)
> +#define SYM_MEM_CLUSTER_SHIFT_MIN	(PAGE_SHIFT_MIN+SYM_MEM_PAGE_ORDER)
> +#define SYM_MEM_CLUSTER_SHIFT_MAX	(PAGE_SHIFT_MAX+SYM_MEM_PAGE_ORDER)
>  #define SYM_MEM_FREE_UNUSED	/* Free unused pages immediately */
>  /*
>   *  Shortest memory chunk is (1<<SYM_MEM_SHIFT), currently 16.
> @@ -165,9 +167,10 @@
>  #define	SYM_CONF_MAX_START (SYM_CONF_MAX_QUEUE-2)
>  #endif
> =20
> -#if	SYM_CONF_MAX_QUEUE > SYM_MEM_CLUSTER_SIZE/8
> +#define SYM_MEM_CLUSTER_SIZE_MIN	(1UL << SYM_MEM_CLUSTER_SHIFT_MIN)
> +#if	SYM_CONF_MAX_QUEUE > SYM_MEM_CLUSTER_SIZE_MIN/8
>  #undef	SYM_CONF_MAX_QUEUE
> -#define	SYM_CONF_MAX_QUEUE (SYM_MEM_CLUSTER_SIZE/8)
> +#define	SYM_CONF_MAX_QUEUE (SYM_MEM_CLUSTER_SIZE_MIN/8)
>  #undef	SYM_CONF_MAX_START
>  #define	SYM_CONF_MAX_START (SYM_CONF_MAX_QUEUE-2)
>  #endif
> @@ -1158,7 +1161,7 @@ typedef struct sym_m_pool {
>  	int nump;
>  	m_vtob_p vtob[VTOB_HASH_SIZE];
>  	struct sym_m_pool *next;
> -	struct sym_m_link h[SYM_MEM_CLUSTER_SHIFT - SYM_MEM_SHIFT + 1];
> +	struct sym_m_link h[SYM_MEM_CLUSTER_SHIFT_MAX - SYM_MEM_SHIFT + 1];
>  } *m_pool_p;
> =20
>  /*
> diff --git a/drivers/scsi/xen-scsifront.c b/drivers/scsi/xen-scsifront.c
> index b376579532452..d003066707340 100644
> --- a/drivers/scsi/xen-scsifront.c
> +++ b/drivers/scsi/xen-scsifront.c
> @@ -68,10 +68,14 @@
>  #define VSCSIIF_MAX_LUN             255
> =20
>  #define VSCSIIF_RING_SIZE	__CONST_RING_SIZE(vscsiif, PAGE_SIZE)
> +#define VSCSIIF_RING_SIZE_MAX	__CONST_RING_SIZE(vscsiif, PAGE_SIZE_MAX)
>  #define VSCSIIF_MAX_REQS	VSCSIIF_RING_SIZE
> +#define VSCSIIF_MAX_REQS_MAX	VSCSIIF_RING_SIZE_MAX
> =20
>  #define vscsiif_grants_sg(_sg)	(PFN_UP((_sg) *		\
>  				sizeof(struct scsiif_request_segment)))
> +#define vscsiif_grants_sg_max(_sg)				\
> +	DIV_ROUND_UP((_sg) * sizeof(struct scsiif_request_segment), PAGE_SIZE_M=
IN)
> =20
>  struct vscsifrnt_shadow {
>  	/* command between backend and frontend */
> @@ -96,7 +100,7 @@ struct vscsifrnt_shadow {
> =20
>  	/* Requested struct scsi_cmnd is stored from kernel. */
>  	struct scsi_cmnd *sc;
> -	int gref[vscsiif_grants_sg(SG_ALL) + SG_ALL];
> +	int gref[vscsiif_grants_sg_max(SG_ALL) + SG_ALL];
>  };
> =20
>  struct vscsifrnt_info {
> @@ -117,8 +121,8 @@ struct vscsifrnt_info {
>  	struct vscsiif_response	ring_rsp;
> =20
>  	spinlock_t shadow_lock;
> -	DECLARE_BITMAP(shadow_free_bitmap, VSCSIIF_MAX_REQS);
> -	struct vscsifrnt_shadow *shadow[VSCSIIF_MAX_REQS];
> +	DECLARE_BITMAP(shadow_free_bitmap, VSCSIIF_MAX_REQS_MAX);
> +	struct vscsifrnt_shadow *shadow[VSCSIIF_MAX_REQS_MAX];

[Severity: High]
Where are PAGE_SIZE_MIN, PAGE_SIZE_MAX, PAGE_SHIFT_MIN, and PAGE_SHIFT_MAX
defined?  None of these macros exist in the tree, so ncr53c8xx,
sym53c8xx_2, and xen-scsifront fail to compile with undeclared identifier
errors (and the #if checks in ncr53c8xx.c and sym_hipd.h evaluate the
undefined identifiers as 0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202031647.1690=
622-1-ericcurtin17@gmail.com?part=3D1
