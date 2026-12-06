Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F9F606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 23:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtSo2/Cx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjLb203lwz2y7r;
	Mon, 07 Dec 2026 10:11:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796598701;
	cv=none; b=WgXtGsL+m7J7kUfsl9RvPRmL9C08ZM3gIopip+9xVG6ApeKghik06VFpNOHmsryzpOVlz2+hFqGVnMbpi3xmAsmItjj6KDtrP4NBQIn2M4ZIp377KFUB+pvVJFQN/2FW6o3mzgP1KhXqXv4UjUi6aOCzv1Ba9ongAx8QffNZ8crmbiK0BGAjp8RQRqmw1oHD5LzngV2kS1QyEG9DQtqMStSAeuxBCWRSVhm3gh1e9D9DS4kWUpcbsq2M+0t63/TiEzZx1b2voLMN+ffwgEWKhFAqDkEsgWEQk1w3g/UpRrmlTI/ckvvLG/DQWdAYin6pFXe8EhMJiTaNYt8QUEa8Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796598701; c=relaxed/relaxed;
	bh=GMOyH1oaDD3mBxfz1iljlT3OWvDc9dXxtFpmdxckEIc=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To; b=QOOvgfFnmO/QRDVimD/OXA1pZKAPUoosJB7iXsnFS0Oec3rUlqx5PWpCuYQBFh+TH5rdYDKqc9l6ex2WEF4U1SIy3MUcmZeRzs3IyvaV5sRVSh4e2fsbrnfXDJo6fU/q0PqJ41GfiCA1q9s0VfGtAlEuNcu7jf3UyYCNTeMF0NtfoMvbf4PmtiI9mGOKwCEUtAJji67XBXyXU+DnTkUEBfmYzas+UQUP+Acc89iayFqb+5hLXKDbT0YXpgFtn0bIGjoJ934OEdFpHiKZOVg2vBERv5OwLCYsWqmS+ubtWopNCXbq5YC2aQdWQoADl/4FEht+feEbSCbu2YV6l0MLgg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtSo2/Cx; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtSo2/Cx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjLb05zV2z2xqt
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 10:11:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1DC3F4073C;
	Sun,  6 Dec 2026 23:11:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B6E1F0092B;
	Sun,  6 Dec 2026 23:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598698;
	bh=GMOyH1oaDD3mBxfz1iljlT3OWvDc9dXxtFpmdxckEIc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=OtSo2/CxhS1DE7sFurC00yYXw/lyKW5IyLZM+KslrNCUitBFkJ2bjBZMQpP/vRieU
	 /lOUUsmQ21XOfNdTBgsmFF1U8wUUqaLVdXSLixfNR0iLhbpFLEj/nGPJlpxntS6OQL
	 VUqQRJXLSHZXgk93lTZqLycQBxcKKdsskD55KJP4ouoirs0RjXFiqlfigTAoXl8s9D
	 3+9ziDa9X/DAEPw/QmSNToETridTlo1cYcCbN4n4HewixSXFccjHNrVX8OmxeNbbf0
	 psoRXaea/O6UMOCsvVKpYW7xfhTf9Ax+ZiMJitd+Kf929XYAhAvdFVp3f5CicAKLjV
	 vqsRPjfCwElWQ==
Date: Sun, 6 Dec 2026 17:11:36 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Narayana Murty N <nnmlinux@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>, sbhat@linux.ibm.com,
	harshpb@linux.ibm.com, gautam@linux.ibm.com,
	Nam Cao <namcao@linutronix.de>, Nilay Shroff <nilay@linux.ibm.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	"Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Farhan Ali <alifm@linux.ibm.com>,
	Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
	Yuanhe Shu <xiangzao@linux.alibaba.com>,
	Vidya Sagar <vidyas@nvidia.com>, Hans Zhang <18255117159@163.com>,
	Miles Krause <mileskrause5200@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>, linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] PCI/MSI: Allow opt-in domain teardown for pSeries
 RTAS
Message-ID: <20261206231136.GA1287832@bhelgaas>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204164141.20530-4-nnmlinux@linux.ibm.com>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:11:42PM +0530, Narayana Murty N wrote:
> PCI per-device MSI domains normally remain in place after their
> MSI/MSI-X vectors are freed. This allows a later allocation to reuse
> the domain, but can leave firmware-managed MSI state out of sync with
> the device when the vectors are disabled and re-enabled across a reset
> or reconfiguration.
> 
> Commit daaa574aba6f ("powerpc/pseries/msi: Switch to
> msi_create_parent_irq_domain()") moved pSeries RTAS MSI release from
> the legacy msi_post_free() callback to the per-device domain's
> msi_ops->msi_teardown() callback. Freeing the vectors does not normally
> destroy that domain. Consequently, neither the firmware teardown nor a
> subsequent msi_ops->msi_prepare() is guaranteed to run across complete
> vector disable/re-enable cycles while the device remains present.
> 
> This series adds a PCI-specific, opt-in domain teardown policy and
> enables it for pSeries. For providers that request it, the domain is
> removed after normal MSI/MSI-X disable and on terminal allocation
> failure, so subsequent allocation creates a new domain and re-runs
> firmware preparation. The domain is retained during internal retry with
> fewer vectors attempts. Providers that do not opt in retain the
> existing behavior.
> 
> The issue was investigated while debugging missing MSI-X delivery,
> NVMe timeouts and subsequent EEH recovery in a pSeries guest with
> a physical NVMe device assigned through VFIO. With the series applied,
> testing on Linux 7.4.0-rc5+ in QEMU/KVM pSeries using direct KVM MSI-X
> completed NVMe initialization and an XFS filesystem mount. The QEMU
> MSI-X shadow changes used during these tests were held in the test
> configuration; the result should not be interpreted as an isolated
> kernel-only A/B comparison.
> 
> The first patch provides the opt-in PCI/MSI infrastructure. The second
> selects it for pSeries to match the RTAS resource lifetime to the MSI
> vector lifetime.
> 
> 
> Narayana Murty N (2):
>   PCI/MSI: Allow opt-in teardown of per-device MSI domains
>   powerpc/pseries/msi: Release RTAS MSI state on vector disable
> 
>  arch/powerpc/platforms/pseries/msi.c |  3 +-
>  drivers/pci/msi/api.c                |  2 ++
>  drivers/pci/msi/irqdomain.c          |  7 +++++
>  drivers/pci/msi/msi.c                | 36 ++++++++++++++++-------
>  drivers/pci/msi/msi.h                |  1 +
>  include/linux/msi.h                  |  4 +++
>  kernel/irq/msi.c                     | 43 ++++++++++++++++++++++++++--
>  7 files changed, 82 insertions(+), 14 deletions(-)

Thomas, let me know if you want me to take this (after your
review/ack).  Otherwise I assume you'll deal with it.

