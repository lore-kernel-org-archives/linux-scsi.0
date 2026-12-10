Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939919;
	b=5DUCywNn9FiEtlVQOqc3b8z3BpazhLddeG8KYzOL5r9UFPekvZiS03IUVxZIWYXkeQny
	 UGism7W3usb5As4av2VzXYETaKa99L9knZUcJdiTRuSot2vzUWrZzCyszMRXi/hK5MkL6
	 +moRi5X4eM/G0qR1iMbOaKSLWnAoMbOdxXfDx116CywARjagID4ejpuezKRXKzOAiRtgg
	 G0O5NtkA0VDHkYhv75YgdTXaceMaMJe1Vkp3RKziZpbNGGch1B7MKSVu5ZEfB3vQf4Qqe
	 JBakhap+xhwW5wwK+74GdqGuDB6wP+MyJO8w9M+2pvSF2bL9QAR4Re/Xrt9f98Tr6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tZCbNZFdnStMQ3CwjT5bHCWrhGaA1k+QQj/6r/Z0e4s=;
	b=3a25+7HwN5ranDUM6z5A1CZ0c+vmpEb9mxBApM6W+Y7yeMKed3ygZPAUOtvwJFNPCKQH
	 iaFhfVrmSx9VJD91IA1yvzun/3UIGs+GgqVuTfuB1LU/UFIYKhKJMBrkMUScEdVAbJmD+
	 D9gzj2hoOsCpWZ78sNQP5J4vQuDQv/IIenbHz4IQfIfhOdJL09+Neoa2fR/LITa6sA4i7
	 bItNZvYHNIrky4yqEQ2hnBR/g+n8fIOb1gZSFca72Kfywyt0V38sXTtshMUrZI9CuJMZR
	 JzGdTRWig9EAIj5K/NJCclNvS6PpEIaKRkc9k8LZV7KWx9qtIQg1U64TIdfOlIYyL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZX41Ajo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174F4606A31D;
	Thu, 10 Dec 2026 21:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZX41Ajo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BB21F0092B;
	Thu, 10 Dec 2026 21:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939918;
	bh=tZCbNZFdnStMQ3CwjT5bHCWrhGaA1k+QQj/6r/Z0e4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oZX41Ajol6vmX0Toi7XCqL31NMH3TQFc1bP/Rm7HitkOPUpGQLLmUowCVyHF1T8mB
	 2tlr7vFyG8zJDEN0eG5Dz1N8pwjnBxpZm0BY02QvJjDWk5ujw0qLeec/7QnucCFtIU
	 d62vVOBL/+JX1xKLJis8IpuyZSANZj8WMtQBBoLcU/YVpiNdXkcFDUqzO3gwn2nVwG
	 qPcNw/lrcH5ztGCnF0y+YruK2Y+IF42AATAwXenQL5RMcRcCkugJbCf5PtImGaELzW
	 1FBaVNSkN4JYTTOzkLErr5juQACO/omBIsF8oxCjWiQvEhU3MxuuRTZlDFKxSZuKNm
	 eqnv690GKtlcA==
Date: Thu, 10 Dec 2026 21:58:36 +0000
From: Yixun Lan <dlan@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11 2/2] scsi: ufs: spacemit: k3: Add UFS Host Controller
 driver
Message-ID: <20261210215836-GKF94693@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
 <20261210-08-k3-ufs-support-v11-2-de2596340591@kernel.org>
 <03f99ae1992a421386576c364b339a27ac5fe443.camel@pengutronix.de>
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
In-Reply-To: <03f99ae1992a421386576c364b339a27ac5fe443.camel@pengutronix.de>

Hi Philipp,

On 14:02 Thu 10 Dec     , Philipp Zabel wrote:
> On Do, 2026-12-10 at 11:06 +0000, Yixun Lan wrote:
> > SpacemiT K3 SoC consist of UFS (Universal Flash Storage) Host Controller
> > which has features compatible with JEDEC UFS 2.2, MIPI UniPro v1.61 and
> > M-PHY v3.0 standard.
> > 
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Tested-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> > Signed-off-by: Yixun Lan <dlan@kernel.org>
> > ---
> >  drivers/ufs/host/Kconfig        |  13 +
> >  drivers/ufs/host/Makefile       |   1 +
> >  drivers/ufs/host/ufs-spacemit.c | 610 ++++++++++++++++++++++++++++++++++++++++
> >  drivers/ufs/host/ufs-spacemit.h |  52 ++++
> >  4 files changed, 676 insertions(+)
> > 
> > diff --git a/drivers/ufs/host/Kconfig b/drivers/ufs/host/Kconfig
> > index ff170c0b6da0..fbc0ecaa3bb4 100644
> > --- a/drivers/ufs/host/Kconfig
> > +++ b/drivers/ufs/host/Kconfig
> > @@ -132,6 +132,19 @@ config SCSI_UFS_VARIABLE_SG_ENTRY_SIZE
> >  	bool
> >  	default y if SCSI_UFS_EXYNOS && SCSI_UFS_CRYPTO
> >  
> > +config SCSI_UFS_SPACEMIT
> > +	tristate "SpacemiT UFS controller driver"
> > +	depends on SCSI_UFSHCD_PLATFORM && (ARCH_SPACEMIT || COMPILE_TEST)
> > +	depends on RESET_CONTROLLER
> 
> This is not a reset controller driver, please drop the dependency.
> 
Right, indeed it's not a reset controller, I got a false report from sashiko.

-- 
Yixun Lan (dlan)
