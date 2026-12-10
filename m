Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905201;
	b=aMFJC9dpiz0RClDvdV7sMwoYd+qaL0hbZclwmlAVPaevBh84MCVvCXTRnwtpPyg/Tmjw
	 /S0So2VmMj137gdbmyx2/x3MnBIxqxBc+F0RaIXf1rdhhxXJ53SZEiipkBHKUXWX+8fHO
	 UNHoRslQv10y8kEBIHA33P6Xm6TKF81LlpCGgtcN+RLm/sBW9iGcCi6bSH84KDxdJL0Am
	 6mB0paXP2SjZZ201noE4YhA1TjBQ2G8TyIul6lrKgG97kRLKe8+fayrEStoDHyqJjPw64
	 uPBvijJ1O9eftPUq64Gi6ngEEnqh/MDxcOia8UHCcFiAxC8GnAdYaOWi8XEopqLJaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905201;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CPURk8S0iYcjI8C+3xw0R5iFwmZuPpSCgy0WdQKhyVM=;
	b=IEHO4AnNgDg6yh4bUdbROdieDjBiLPoO9hCrOrU6BCGtdsEfixedKqesGq7ZfiUVz3do
	 74s8O5+uQcZLnY/Td0dBsWieKCB5ii+QvveluX9q5aDheRTQCZ+1pu+gdvyu7I7koNPa4
	 hp4iOAaJc7xoYBbPaNttqU9yWHPPPHn9AaLGT5uBJ5ay1OQJWFoqGBVwqvKmBadKQP8Nv
	 aWTyi6AkjH8evU80kCyGhu/2Avs76suwK6EQO0pr188j4CAYMn4MDd74g1LZEtiHo17KI
	 SZqMIKjksGdV47IMzKjpximjh4yMd/htZsyVP611g1kctlnDqm4oCV6HZMco+sJhZBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAKkZAB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D243606A325;
	Thu, 10 Dec 2026 12:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAKkZAB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97791F0092B;
	Thu, 10 Dec 2026 12:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905201;
	bh=CPURk8S0iYcjI8C+3xw0R5iFwmZuPpSCgy0WdQKhyVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QAKkZAB1m7/PKDq3YHgw16tt+LkC9NP34E0aS4X1tKOC3UebVcNByQ0e0mvqcgua9
	 PjXu+HzpY8HhGBYJJpaKUwrsQyZF3UNfpfuEvgpqp0Qx2wCiXm8199rJVR2xFN6GPL
	 D7J1f8ipQvU3igv8BwNAsRlaJ+VIHTYaGCtFgeUM20mVipY1F1LPeWZyiUcCFKGozt
	 jdDCTi5lmBLiiOaybr9jDhvnX8G//Vpsocc4PU/wYmveqaC0/60z3w/umw6UdxWIHp
	 nPZHqDKmdxtKhTOotJ4ll8iDBdZox36lKJClABxbovpL7QNb+8FrP48qsYkAAkBO3G
	 fv8GnxFBrYtJg==
Date: Thu, 10 Dec 2026 12:19:58 +0000
From: Yixun Lan <dlan@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>, linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v11 0/2] Add UFS Host driver support for SpacemiT K3 SoC
Message-ID: <20261210121958-GKE94693@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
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
In-Reply-To: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>

Hi James E.J. Bottomley, Martin K. Petersen

On 11:06 Thu 10 Dec     , Yixun Lan wrote:
> This series try to add UFS support for SpacemiT K3 SoC, the controller
> components consists of System Bus Interface Unit, UFS Host Controller
> Interface, UFS Transport Protocol Layer, UFS Host Registers, Device
> Management Entity (DME), Transport Layer, Network Layer, Data Link
> Layer, PHY Adapter Layer, and M-PHY Interface. A more detail functional
> block diagram can be found in SpacemiT website, chapter 9.7.3 [1]
> 

Just want to ping this patch and wonder if there is any chance to
queue it for v7.5 merge window, or already too late?

There still are three reports from sashiko [3] which I don't consider
as real problem, but rather than nitpick.. 

The only problem I've seen for now, is boards using YMTC UFS storage,
which need to do specific step - "change to FASTAUTO, then FAST", 
see patch [4], this patch probably needs more development time,
confirm and clarify with SoC vendor side and do experiment to verify,
I'd expect it to be iterated separately, base on top of this one.

What do you think? Please let me know, thank you!

Link: https://lore.kernel.org/all/sashiko-outbox-260905@kernel.org/ [3]
Link: https://lore.kernel.org/all/20261124-fastauto-v1-1-32ec8da5af04@exein.io/ [4]


Yixun Lan

> The DTS patch has been set in this series [2], Please grab and apply
> if want to test.
> 
> Enable UFSHCD_CAP_KEEP_AUTO_BKOPS_ENABLED_EXCEPT_SUSPEND,
> This allows the device auto-bkops to be always enabled except
> during suspend (both runtime and suspend), with this feature,
> the BKOPS interrupt (log below) isn't reported anymore.
> 
> [  806.710763] ufshcd-spacemit c0e00000.ufshc: ufshcd_bkops_exception_event_handler: device raised urgent BKOPS exception for bkops status 1
> 
> Link: https://spacemit.com/community/document/info?nodepath=hardware/key_stone/k3/k3_docs/k3_usermanual/09_memory_storage.md&lang=en [1]
> Link: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org [2]
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v11:
> - depend RESET_CONTROLLER
> - use warn limited print
> - handle return value of ufshcd_dme_set()
> - drop ufs_spacemit_host which not used
> - make ufs_spacemit_dme_attr_val as vendor specific
> - rework ufs_spacemit_pwr_change_notify() for configuring M-PHY
> - rework ufs_spacemit_check_hibern8(), use jiffies time delay
> - Link to v10: https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org
> 
> Changes in v10:
> - clean up some unncessary documentation comments
> - fix check of ufs_spacemit_uniprov1p6_init()
> - drop header files and macros
> - drop a duplicate tag
> - Link to v9: https://patch.msgid.link/20261128-08-k3-ufs-support-v9-0-d27deb096d1e@kernel.org
> 
> Changes in v9:
> - return check of ufs_spacemit_dme_set()
> - drop spacemit_ufs_set_dev_cap()
> - log ->saved_err 
> - sort macro definition
> - Link to v8: https://patch.msgid.link/20261116-08-k3-ufs-support-v8-0-e3b256972dd4@kernel.org
> 
> Changes in v8:
> - enable UFSHCD_CAP_KEEP_AUTO_BKOPS_ENABLED_EXCEPT_SUSPEND
> - rename to "ref_clk", see explanation in patch
> - add delay between enable clk & deassert reset
> - respect bRefClkGatingWaitTime, add wait delay
> - drop comment of ufs_hba_spacemit_vops, which got CI complaint
> - rebase to v7.4-rc1
> - Link to v7: https://patch.msgid.link/20261002-08-k3-ufs-support-v7-0-bb39007ff9ae@kernel.org
> 
> Changes in v7:
> - check err return value of ufs_spacemit_quirk_host_pa_saveconfigtime()
> - Link to v6: https://patch.msgid.link/20260921-08-k3-ufs-support-v6-0-3479768a2299@kernel.org
> 
> Changes in v6:
> - drop unused macro and dev_req_params
> - use global PX_xx macros
> - fix axi clock name
> - drop dts patch
> - collect tags
> - Link to v5: https://patch.msgid.link/20260916-08-k3-ufs-support-v5-0-1f5d71f1027d@kernel.org
> 
> Changes in v5:
> - adjust clock names
> - add runtime power support
> - collect tags
> - Link to v4: https://patch.msgid.link/20260908-08-k3-ufs-support-v4-0-22aa2bd97d3b@kernel.org
> 
> Changes in v4:
> - fix clock and reset settings
> - drop function which retrieve value of tx_lanes
> - propagate return error of ufs_spacemit_dme_set()
> - check return value ufs_spacemit_check_hibern8()
> - drop call to ufshcd_vops_phy_initialization()
> - handle compiling warning if CONFIG_OF not enabled
>  add __maybe_unused to ufs_spacemit_of_match
> - Link to v3: https://patch.msgid.link/20260806-08-k3-ufs-support-v3-0-037fb322acdb@kernel.org
> 
> Changes in v3:
> - collect tags
> - fix dt-binding warning reported-by sashiko
> - fix low freq in opp-2 table
> - fix err checking in check_hibern8()
> - propagate err code in link_startup_notify()
> - update documents for event_notify()
> - ufs clock driver is merged into v7.3-rc1, update cover letter
> - Link to v2: https://patch.msgid.link/20260725-08-k3-ufs-support-v2-0-45036a2a2418@kernel.org
> 
> Changes in v2:
> - fix missing interrupts property
> - move ufs node to k3-com260.dtsi
> - convert freq-table-hz to operating-points-v2
> - rework reset_control, fix header and drop global variable
> - drop dump_host_regs() debug interface
> - converge and refactor dme_set() operations
> - massive reduce of busy delay() loops
> - drop vendor specific hce_enable_notify(), fallback to default
> - drop unused member from struct ufs_spacemit_host
> - add COMPILE_TEST support to Kconfig
> - comment style fix
> - Link to v1: https://patch.msgid.link/20260702-08-k3-ufs-support-v1-0-1a64a3ab128f@kernel.org
> 
> ---
> Yixun Lan (2):
>       scsi: ufs: spacemit: dt-bindings: Add UFS controller for K3 SoC
>       scsi: ufs: spacemit: k3: Add UFS Host Controller driver
> 
>  .../devicetree/bindings/ufs/spacemit,k3-ufshc.yaml |  56 ++
>  drivers/ufs/host/Kconfig                           |  13 +
>  drivers/ufs/host/Makefile                          |   1 +
>  drivers/ufs/host/ufs-spacemit.c                    | 610 +++++++++++++++++++++
>  drivers/ufs/host/ufs-spacemit.h                    |  52 ++
>  5 files changed, 732 insertions(+)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260605-08-k3-ufs-support-c8b308e415e2
> 
> Best regards,
> --  
> Yixun Lan <dlan@kernel.org>
> 
