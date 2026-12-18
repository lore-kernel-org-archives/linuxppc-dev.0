Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB86606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 06:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AkZxAUSu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrHnF0ddDz2ySp;
	Fri, 18 Dec 2026 17:29:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797575377;
	cv=none; b=KbeucmIUHNq66q4VzVI4Hsujvzh3iVv7A7VplmUWBkWjLMfyNWxPmQCOT7fk/B6J3PzG5hMIBhjUZL4hKPUyyOWooSmCLFnWb9BrLdWnUhhh4jmOMYqjloO6nAYDCq2Ch/NjS2X21UH8vAlucdCPk7V3R06s+ZmwYZie8zPRwROuRxxtuyxYNErv7QSfaX4ZgLpmMtZhPbRpHB3kgKTOj/KlPwSNM0bBSkOylYaRzQNAdOUhcbw908GEaTdME9mCrXSxxSMlIy4yr2mC7Y2CXcNQYUiMhOqhce8nZKis8g1cI/utnPKwBXaGWQBEXGRz5NPUNcOO8aQPnGun8EOUgA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797575377; c=relaxed/relaxed;
	bh=xRnigyxXvRvF6TgLnZ//PLfMOH3MnJTvi3po3ZzaBcQ=;
	h=Date:From:To:Cc:Subject:Message-ID; b=OGVizo3Kln9kh7QHg+Z8+hbGAhHenaqbtcLeT4aneMgq1kc6BvpfCLj4sDnklF915fpEVITCW76dYVTzd51QOpil99aNJb1rPdmke2CN0ZNfZb4riVceQQM/hIomTzsdqu3Os1D5U7BqY4Js6nyKNV4mQAh/gDH8nb4//iNoYnSxMH/Z/tH4ztpEvQa7SCPpEdNV9w/32P3rFbgmXi0uDOFFW6LcSK1ETFWK4W1DJwfSYJLcePSmsDVPUNk8g32Rqr775UGcvYnZ+dl3ia/7poXGkRRYiO4uo4UyvNukfEcHfxJVxSVo4Y7jw+WK+31o43qxDnhC5Eal03w0qFEcJQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AkZxAUSu; dkim-atps=neutral; spf=pass (client-ip=192.198.163.6; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AkZxAUSu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.6; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrHnB6f1hz3bnr
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 17:29:34 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797575375; x=1829111375;
  h=date:from:to:cc:subject:message-id;
  bh=TIX6zXsKhq24rn3NF7DF46l7MmR3F1dVKOhzVkNYHkQ=;
  b=AkZxAUSuOmVOJ4ka7Pe8PcKj7PpejTgpPaLFhMeHZA/Gx8PAgxWOrJJm
   drAqxbFOtcKbT5l2uE7OVSUe64HUO52fkx31d9BHcG+t2C4W6yITI3Wge
   DVfnkpW/ZwdNeHg/iDXfS3mu/aItQ+zeoMhdKzHEBOa7t3wu0aAdELbzq
   xcYn8OY2ANW0EW2VP62R9jiJLTpVN4cYqu3OFnL447zzmqcMqe26jln22
   M/8vUIzvrStEP06wzKsfI79mBjSHB9+Q2/NUznNT4SpSmDtqQn08K5CK1
   3g4wykakQw7Pbr0M4NdjRVnIsa0n22qqY9veSAzEZKRZ8KRahfeDggEfn
   g==;
X-CSE-ConnectionGUID: NQAppJ3ZTzqCOSYeQdYOIg==
X-CSE-MsgGUID: 4kg4z0L0SOKwIjekZVmJWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="183165"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="183165"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:29:27 -0800
X-CSE-ConnectionGUID: 181HhI++Sx+xVhQoBZWWYw==
X-CSE-MsgGUID: XW/oDKO7RUe1C98kW3p4kA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18673920"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 17 Dec 2026 22:29:24 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeRT0-00000000Php-031r;
	Fri, 18 Dec 2026 06:29:22 +0000
Date: Fri, 18 Dec 2026 14:28:58 +0800
From: kernel test robot <lkp@intel.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [powerpc:next] BUILD SUCCESS
 18aa406c518c80e1665c73b7295b7c7a4e296a17
Message-ID: <20261218142858.qs48diUl-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next
branch HEAD: 18aa406c518c80e1665c73b7295b7c7a4e296a17  KVM: PPC: Book3S PR: Fix off-by-one in SLB index bounds checks

elapsed time: 1715m

configs tested: 1086
configs skipped: 19

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     alldefconfig    clang-17
alpha                      allnoconfig    gcc-16.2.0
alpha                     allyesconfig    gcc-16.2.0
alpha                        defconfig    gcc-16.2.0
alpha         randconfig-2000-20261216    gcc-10.5.0
alpha         randconfig-2000-20261217    gcc-8.5.0
alpha         randconfig-2000-20261218    gcc-16.2.0
alpha         randconfig-2001-20261216    gcc-10.5.0
alpha         randconfig-2001-20261217    gcc-8.5.0
alpha         randconfig-2001-20261218    gcc-16.2.0
alpha         randconfig-2200-20261216    gcc-14.4.0 smatch
alpha         randconfig-2200-20261217    gcc-15.3.0 smatch
alpha         randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-r2101-20261217    gcc-16.2.0 cocci
alpha        randconfig-r2104-20261217    clang-23   cocci
alpha        randconfig-r2105-20261216    clang-24   cocci
alpha        randconfig-r2106-20261217    gcc-11.5.0 cocci
alpha        randconfig-r2108-20261217    gcc-8.5.0  cocci
alpha        randconfig-r2110-20261217    gcc-10.5.0 cocci
alpha        randconfig-r2300-20261217    clang-17   sparse
alpha        randconfig-r2302-20261216    gcc-11.5.0 sparse
alpha        randconfig-r2302-20261216    gcc-14     sparse
alpha        randconfig-r2304-20261216    clang-24   sparse
alpha        randconfig-r2305-20261216    gcc-8.5.0  sparse
alpha        randconfig-r2306-20261217    gcc-8.5.0  sparse
alpha        randconfig-r2309-20261216    gcc-16.2.0 sparse
alpha        randconfig-r2309-20261217    gcc-8.5.0  sparse
alpha        randconfig-r2311-20261217    gcc-8.5.0  sparse
arc                       allmodconfig    clang-24
arc                        allnoconfig    gcc-16.2.0
arc                       allyesconfig    clang-24
arc                   axs103_defconfig    clang-24
arc                          defconfig    gcc-16.2.0
arc           randconfig-2000-20261216    gcc-14.4.0
arc           randconfig-2000-20261217    gcc-11.5.0
arc           randconfig-2000-20261218    gcc-8.5.0
arc           randconfig-2001-20261216    gcc-14.4.0
arc           randconfig-2001-20261217    gcc-11.5.0
arc           randconfig-2001-20261218    gcc-8.5.0
arc           randconfig-2002-20261216    gcc-14.4.0
arc           randconfig-2002-20261217    gcc-11.5.0
arc           randconfig-2002-20261218    gcc-8.5.0
arc           randconfig-2003-20261216    gcc-14.4.0
arc           randconfig-2003-20261217    gcc-11.5.0
arc           randconfig-2003-20261218    gcc-8.5.0
arc           randconfig-2004-20261216    gcc-14.4.0
arc           randconfig-2004-20261217    gcc-11.5.0
arc           randconfig-2004-20261218    gcc-8.5.0
arc           randconfig-2005-20261216    gcc-14.4.0
arc           randconfig-2005-20261217    gcc-11.5.0
arc           randconfig-2005-20261218    gcc-8.5.0
arc           randconfig-2006-20261216    clang-17
arc           randconfig-2006-20261217    clang-24
arc           randconfig-2006-20261218    clang-24
arc           randconfig-2007-20261216    clang-17
arc           randconfig-2007-20261217    clang-24
arc           randconfig-2007-20261218    clang-24
arc           randconfig-2200-20261216    gcc-10.5.0 smatch
arc           randconfig-2200-20261217    gcc-8.5.0  smatch
arc           randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-r2100-20261216    gcc-8.5.0  cocci
arc          randconfig-r2100-20261217    gcc-16.2.0 cocci
arc          randconfig-r2101-20261216    gcc-8.5.0  cocci
arc          randconfig-r2101-20261217    gcc-10.5.0 cocci
arc          randconfig-r2102-20261216    clang-17   cocci
arc          randconfig-r2104-20261216    clang-24   cocci
arc          randconfig-r2104-20261217    gcc-8.5.0  cocci
arc          randconfig-r2106-20261217    gcc-16.2.0 cocci
arc          randconfig-r2108-20261217    gcc-10.5.0 cocci
arc          randconfig-r2109-20261216    clang-24   cocci
arc          randconfig-r2110-20261216    gcc-8.5.0  cocci
arc          randconfig-r2110-20261217    gcc-13.5.0 cocci
arc          randconfig-r2301-20261217    gcc-16.2.0 sparse
arc          randconfig-r2303-20261217    gcc-16.2.0 sparse
arc          randconfig-r2306-20261217    gcc-10.5.0 sparse
arc          randconfig-r2306-20261217    gcc-12.5.0 sparse
arc          randconfig-r2308-20261218    gcc-11.5.0 sparse
arc          randconfig-r2311-20261216    gcc-16.2.0 sparse
arc          randconfig-r2311-20261216    gcc-8.5.0  sparse
arm                       alldefconfig    gcc-16.2.0
arm                        allnoconfig    gcc-16.2.0
arm                       allyesconfig    clang-24
arm                aspeed_g5_defconfig    clang-17
arm                 clps711x_defconfig    clang-19
arm                          defconfig    gcc-16.2.0
arm                   exynos_defconfig    clang-17
arm                   exynos_defconfig    gcc-16.2.0
arm                    h3600_defconfig    clang-17
arm                     hisi_defconfig    clang-24
arm                imx_v6_v7_defconfig    clang-19
arm               integrator_defconfig    clang-24
arm               jornada720_defconfig    clang-24
arm                  lpc32xx_defconfig    clang-17
arm            milbeaut_m10v_defconfig    gcc-16.2.0
arm                 mvebu_v5_defconfig    clang-17
arm                 mvebu_v7_defconfig    gcc-16.2.0
arm                  nhk8815_defconfig    clang-24
arm                   pxa910_defconfig    gcc-16.2.0
arm           randconfig-2000-20261216    gcc-8.5.0
arm           randconfig-2000-20261217    clang-17
arm           randconfig-2000-20261218    clang-18
arm           randconfig-2001-20261216    gcc-8.5.0
arm           randconfig-2001-20261217    clang-17
arm           randconfig-2001-20261218    clang-18
arm           randconfig-2002-20261216    gcc-8.5.0
arm           randconfig-2002-20261217    clang-17
arm           randconfig-2002-20261218    clang-18
arm           randconfig-2003-20261216    clang-17
arm           randconfig-2003-20261217    clang-24
arm           randconfig-2003-20261218    clang-24
arm           randconfig-2004-20261216    clang-17
arm           randconfig-2004-20261217    clang-24
arm           randconfig-2004-20261218    clang-24
arm           randconfig-2005-20261216    clang-17
arm           randconfig-2005-20261217    clang-24
arm           randconfig-2005-20261218    clang-24
arm           randconfig-2006-20261216    clang-17
arm           randconfig-2006-20261217    clang-24
arm           randconfig-2006-20261218    clang-24
arm           randconfig-2200-20261216    gcc-16.2.0 smatch
arm           randconfig-2200-20261217    gcc-13.5.0 smatch
arm           randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-r2100-20261217    gcc-10.5.0 cocci
arm          randconfig-r2100-20261218    clang-24   cocci
arm          randconfig-r2101-20261217    clang-23   cocci
arm          randconfig-r2105-20261216    gcc-9.5.0  cocci
arm          randconfig-r2105-20261217    gcc-10.5.0 cocci
arm          randconfig-r2106-20261216    clang-19   cocci
arm          randconfig-r2108-20261216    gcc-8.5.0  cocci
arm          randconfig-r2109-20261216    gcc-10.5.0 cocci
arm          randconfig-r2300-20261216    clang-24   sparse
arm          randconfig-r2301-20261216    clang-24   sparse
arm          randconfig-r2301-20261217    clang-24   sparse
arm          randconfig-r2301-20261218    gcc-13.5.0 sparse
arm          randconfig-r2310-20261216    gcc-9.5.0  sparse
arm          randconfig-r2310-20261217    gcc-10.5.0 sparse
arm          randconfig-r2310-20261218    gcc-11.5.0 sparse
arm                      rpc_defconfig    clang-24
arm                  s3c6400_defconfig    clang-17
arm                    sama5_defconfig    clang-24
arm                  socfpga_defconfig    clang-24
arm                spear13xx_defconfig    clang-24
arm                    u8500_defconfig    clang-17
arm                 vexpress_defconfig    clang-24
arm                  wpcm450_defconfig    clang-24
arm                  wpcm450_defconfig    gcc-16.2.0
arm64                     allmodconfig    clang-24
arm64                      allnoconfig    gcc-16.2.0
arm64                        defconfig    gcc-16.2.0
arm64         randconfig-2000-20261216    gcc-8.5.0
arm64         randconfig-2000-20261217    clang-17
arm64         randconfig-2000-20261218    clang-18
arm64         randconfig-2001-20261216    gcc-8.5.0
arm64         randconfig-2001-20261217    clang-17
arm64         randconfig-2001-20261218    clang-18
arm64         randconfig-2002-20261216    gcc-8.5.0
arm64         randconfig-2002-20261217    clang-17
arm64         randconfig-2002-20261218    clang-18
arm64         randconfig-2003-20261216    gcc-14.4.0
arm64         randconfig-2003-20261217    gcc-16.2.0
arm64         randconfig-2003-20261218    gcc-16.2.0
arm64         randconfig-2004-20261216    gcc-14.4.0
arm64         randconfig-2004-20261217    gcc-16.2.0
arm64         randconfig-2004-20261218    gcc-16.2.0
arm64         randconfig-2005-20261216    gcc-14.4.0
arm64         randconfig-2005-20261217    gcc-16.2.0
arm64         randconfig-2005-20261218    gcc-16.2.0
arm64         randconfig-2006-20261216    gcc-14.4.0
arm64         randconfig-2006-20261217    gcc-16.2.0
arm64         randconfig-2006-20261218    gcc-16.2.0
arm64         randconfig-2200-20261216    gcc-13.5.0 smatch
arm64         randconfig-2200-20261217    gcc-12.5.0 smatch
arm64         randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-r2100-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2101-20261216    clang-20   cocci
arm64        randconfig-r2101-20261216    gcc-9.5.0  cocci
arm64        randconfig-r2103-20261217    clang-17   cocci
arm64        randconfig-r2105-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2106-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2106-20261217    gcc-14.4.0 cocci
arm64        randconfig-r2108-20261217    gcc-11.5.0 cocci
arm64        randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64        randconfig-r2111-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2111-20261218    gcc-8.5.0  cocci
arm64        randconfig-r2301-20261216    gcc-10.5.0 sparse
arm64        randconfig-r2302-20261216    clang-24   sparse
arm64        randconfig-r2302-20261217    clang-24   sparse
arm64        randconfig-r2303-20261216    gcc-8.5.0  sparse
arm64        randconfig-r2303-20261217    clang-17   sparse
arm64        randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64        randconfig-r2305-20261217    clang-24   sparse
arm64        randconfig-r2307-20261217    gcc-8.5.0  sparse
arm64        randconfig-r2308-20261216    gcc-9.5.0  sparse
arm64        randconfig-r2308-20261218    gcc-16.2.0 sparse
arm64        randconfig-r2309-20261216    gcc-8.5.0  sparse
arm64        randconfig-r2309-20261218    gcc-11.5.0 sparse
arm64        randconfig-r2310-20261218    gcc-16.2.0 sparse
csky                      allmodconfig    gcc-16.2.0
csky                       allnoconfig    gcc-16.2.0
csky                         defconfig    clang-19
csky                         defconfig    gcc-16.2.0
csky          randconfig-2000-20261216    gcc-12.5.0
csky          randconfig-2000-20261217    gcc-13.5.0
csky          randconfig-2000-20261218    gcc-16.2.0
csky          randconfig-2001-20261216    gcc-12.5.0
csky          randconfig-2001-20261217    gcc-13.5.0
csky          randconfig-2001-20261218    gcc-16.2.0
csky          randconfig-2002-20261216    gcc-14.4.0
csky          randconfig-2002-20261217    gcc-16.2.0
csky          randconfig-2002-20261218    gcc-16.2.0
csky          randconfig-2003-20261216    gcc-14.4.0
csky          randconfig-2003-20261217    gcc-16.2.0
csky          randconfig-2003-20261218    gcc-16.2.0
csky          randconfig-2200-20261216    gcc-16.2.0 smatch
csky          randconfig-2200-20261217    gcc-11.5.0 smatch
csky          randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-r2101-20261217    clang-17   cocci
csky         randconfig-r2102-20261216    gcc-9.5.0  cocci
csky         randconfig-r2103-20261216    clang-24   cocci
csky         randconfig-r2103-20261217    gcc-16.2.0 cocci
csky         randconfig-r2103-20261218    clang-24   cocci
csky         randconfig-r2104-20261216    gcc-13.5.0 cocci
csky         randconfig-r2107-20261216    gcc-8.5.0  cocci
csky         randconfig-r2108-20261217    clang-23   cocci
csky         randconfig-r2301-20261216    gcc-8.5.0  sparse
csky         randconfig-r2302-20261216    gcc-14.4.0 sparse
csky         randconfig-r2304-20261216    gcc-10.5.0 sparse
csky         randconfig-r2305-20261216    gcc-14.4.0 sparse
csky         randconfig-r2307-20261216    gcc-9.5.0  sparse
csky         randconfig-r2307-20261217    gcc-12.5.0 sparse
csky         randconfig-r2307-20261218    gcc-11.5.0 sparse
csky         randconfig-r2307-20261218    gcc-16.2.0 sparse
csky         randconfig-r2310-20261216    gcc-16.2.0 sparse
csky         randconfig-r2311-20261217    gcc-8.5.0  sparse
hexagon                   allmodconfig    gcc-16.2.0
hexagon                    allnoconfig    gcc-16.2.0
hexagon                      defconfig    gcc-16.2.0
hexagon       randconfig-2000-20261216    gcc-12.5.0
hexagon       randconfig-2000-20261217    gcc-13.5.0
hexagon       randconfig-2000-20261218    gcc-16.2.0
hexagon       randconfig-2001-20261216    gcc-12.5.0
hexagon       randconfig-2001-20261217    gcc-13.5.0
hexagon       randconfig-2001-20261218    gcc-16.2.0
hexagon       randconfig-2002-20261216    clang-24
hexagon       randconfig-2002-20261217    clang-24
hexagon       randconfig-2002-20261218    clang-24
hexagon       randconfig-2003-20261216    clang-24
hexagon       randconfig-2003-20261217    clang-24
hexagon       randconfig-2003-20261218    clang-24
hexagon       randconfig-2200-20261216    clang-24   smatch
hexagon       randconfig-2200-20261217    clang-24   smatch
hexagon       randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-r2100-20261216    clang-24   cocci
hexagon      randconfig-r2102-20261217    gcc-10.5.0 cocci
hexagon      randconfig-r2102-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2103-20261216    gcc-8.5.0  cocci
hexagon      randconfig-r2105-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2106-20261217    gcc-10.5.0 cocci
hexagon      randconfig-r2107-20261216    gcc-10.5.0 cocci
hexagon      randconfig-r2107-20261217    gcc-14.4.0 cocci
hexagon      randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2109-20261217    clang-23   cocci
hexagon      randconfig-r2109-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2110-20261216    gcc-8.5.0  cocci
hexagon      randconfig-r2111-20261216    clang-19   cocci
hexagon      randconfig-r2305-20261216    gcc-10.5.0 sparse
hexagon      randconfig-r2306-20261216    gcc-16.2.0 sparse
hexagon      randconfig-r2309-20261216    gcc-9.5.0  sparse
hexagon      randconfig-r2309-20261217    gcc-10.5.0 sparse
hexagon      randconfig-r2310-20261216    gcc-15.3.0 sparse
hexagon      randconfig-r2310-20261216    gcc-8.5.0  sparse
i386                       allnoconfig    gcc-16.2.0
i386                         defconfig    gcc-16.2.0
i386          randconfig-1000-20261217    gcc-14
i386          randconfig-1001-20261217    gcc-14
i386          randconfig-1002-20261217    gcc-14
i386          randconfig-1003-20261217    gcc-14
i386          randconfig-2000-20261216    gcc-14
i386          randconfig-2000-20261217    gcc-14
i386          randconfig-2000-20261218    clang-23
i386          randconfig-2001-20261216    gcc-14
i386          randconfig-2001-20261217    gcc-14
i386          randconfig-2001-20261218    clang-23
i386          randconfig-2002-20261216    gcc-14
i386          randconfig-2002-20261217    gcc-14
i386          randconfig-2002-20261218    clang-23
i386          randconfig-2003-20261216    gcc-14
i386          randconfig-2003-20261217    gcc-14
i386          randconfig-2003-20261218    clang-23
i386          randconfig-2004-20261216    gcc-14
i386          randconfig-2004-20261217    gcc-14
i386          randconfig-2004-20261218    clang-23
i386          randconfig-2005-20261216    gcc-14
i386          randconfig-2005-20261217    gcc-14
i386          randconfig-2005-20261218    clang-23
i386          randconfig-2006-20261216    clang-23
i386          randconfig-2006-20261217    gcc-14
i386          randconfig-2006-20261218    gcc-14
i386          randconfig-2007-20261216    clang-23
i386          randconfig-2007-20261217    gcc-14
i386          randconfig-2007-20261218    gcc-14
i386          randconfig-2008-20261216    clang-23
i386          randconfig-2008-20261217    gcc-14
i386          randconfig-2008-20261218    gcc-14
i386          randconfig-2009-20261216    clang-23
i386          randconfig-2009-20261217    gcc-14
i386          randconfig-2009-20261218    gcc-14
i386          randconfig-2010-20261216    clang-23
i386          randconfig-2010-20261217    gcc-14
i386          randconfig-2010-20261218    gcc-14
i386          randconfig-2011-20261216    clang-23
i386          randconfig-2011-20261217    gcc-14
i386          randconfig-2011-20261218    gcc-14
i386          randconfig-2012-20261216    clang-23
i386          randconfig-2012-20261217    gcc-14
i386          randconfig-2012-20261218    gcc-14
i386          randconfig-2100-20261216    clang-23   cocci
i386          randconfig-2100-20261217    gcc-14     cocci
i386          randconfig-2100-20261218    clang-23   cocci
i386          randconfig-2101-20261216    clang-23   cocci
i386          randconfig-2101-20261217    gcc-14     cocci
i386          randconfig-2101-20261218    clang-23   cocci
i386          randconfig-2102-20261216    clang-23   cocci
i386          randconfig-2102-20261217    gcc-14     cocci
i386          randconfig-2102-20261218    clang-23   cocci
i386          randconfig-2103-20261216    clang-23   cocci
i386          randconfig-2103-20261217    gcc-14     cocci
i386          randconfig-2103-20261218    clang-23   cocci
i386          randconfig-2104-20261216    clang-23   cocci
i386          randconfig-2104-20261217    gcc-14     cocci
i386          randconfig-2104-20261218    clang-23   cocci
i386          randconfig-2105-20261216    clang-23   cocci
i386          randconfig-2105-20261217    gcc-14     cocci
i386          randconfig-2105-20261218    clang-23   cocci
i386          randconfig-2200-20261216    gcc-14     smatch
i386          randconfig-2200-20261217    gcc-14     smatch
i386          randconfig-2200-20261218    gcc-14     smatch
i386          randconfig-2300-20261216    gcc-14     sparse
i386          randconfig-2300-20261217    gcc-14     sparse
i386          randconfig-2301-20261216    gcc-14     sparse
i386          randconfig-2301-20261217    gcc-14     sparse
i386          randconfig-2302-20261216    gcc-14     sparse
i386          randconfig-2302-20261217    gcc-14     sparse
i386         randconfig-r2101-20261217    gcc-8.5.0  cocci
i386         randconfig-r2106-20261218    gcc-8.5.0  cocci
i386         randconfig-r2107-20261217    clang-23   cocci
i386         randconfig-r2110-20261217    gcc-16.2.0 cocci
i386         randconfig-r2111-20261217    gcc-14.4.0 cocci
i386         randconfig-r2301-20261216    clang-23   sparse
i386         randconfig-r2303-20261216    clang-24   sparse
i386         randconfig-r2303-20261217    clang-24   sparse
i386         randconfig-r2306-20261217    gcc-8.5.0  sparse
i386         randconfig-r2308-20261216    gcc-15.3.0 sparse
i386         randconfig-r2308-20261217    gcc-8.5.0  sparse
i386         randconfig-r2310-20261216    gcc-9.5.0  sparse
i386         randconfig-r2310-20261217    gcc-8.5.0  sparse
loongarch                 allmodconfig    clang-24
loongarch                  allnoconfig    gcc-16.2.0
loongarch                    defconfig    clang-22
loongarch     randconfig-2000-20261216    gcc-10.5.0
loongarch     randconfig-2000-20261217    gcc-8.5.0
loongarch     randconfig-2000-20261218    gcc-12.5.0
loongarch     randconfig-2001-20261216    gcc-10.5.0
loongarch     randconfig-2001-20261217    gcc-8.5.0
loongarch     randconfig-2001-20261218    gcc-12.5.0
loongarch     randconfig-2002-20261216    clang-24
loongarch     randconfig-2002-20261217    clang-24
loongarch     randconfig-2002-20261218    clang-24
loongarch     randconfig-2003-20261216    clang-24
loongarch     randconfig-2003-20261217    clang-24
loongarch     randconfig-2003-20261218    clang-24
loongarch     randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch     randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch     randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-r2103-20261216    gcc-8.5.0  cocci
loongarch    randconfig-r2104-20261218    clang-24   cocci
loongarch    randconfig-r2105-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2106-20261216    clang-24   cocci
loongarch    randconfig-r2106-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2107-20261217    gcc-10.5.0 cocci
loongarch    randconfig-r2107-20261218    gcc-8.5.0  cocci
loongarch    randconfig-r2108-20261217    clang-23   cocci
loongarch    randconfig-r2109-20261216    gcc-8.5.0  cocci
loongarch    randconfig-r2109-20261217    gcc-16.2.0 cocci
loongarch    randconfig-r2110-20261216    clang-24   cocci
loongarch    randconfig-r2302-20261217    clang-17   sparse
loongarch    randconfig-r2302-20261217    clang-24   sparse
loongarch    randconfig-r2303-20261216    gcc-11.5.0 sparse
loongarch    randconfig-r2305-20261216    clang-24   sparse
loongarch    randconfig-r2305-20261217    clang-24   sparse
m68k                      allmodconfig    gcc-16.2.0
m68k                       allnoconfig    gcc-16.2.0
m68k                      allyesconfig    clang-24
m68k                   amiga_defconfig    clang-17
m68k                   atari_defconfig    gcc-16.2.0
m68k                         defconfig    clang-22
m68k                m5275evb_defconfig    gcc-16.2.0
m68k                 mvme147_defconfig    gcc-16.2.0
m68k                     q40_defconfig    clang-24
m68k          randconfig-2000-20261216    gcc-10.5.0
m68k          randconfig-2000-20261217    gcc-8.5.0
m68k          randconfig-2000-20261218    gcc-16.2.0
m68k          randconfig-2001-20261216    gcc-10.5.0
m68k          randconfig-2001-20261217    gcc-8.5.0
m68k          randconfig-2001-20261218    gcc-16.2.0
m68k          randconfig-2200-20261216    gcc-11.5.0 smatch
m68k          randconfig-2200-20261217    gcc-10.5.0 smatch
m68k          randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-r2101-20261217    gcc-8.5.0  cocci
m68k         randconfig-r2102-20261216    gcc-14.4.0 cocci
m68k         randconfig-r2103-20261216    clang-20   cocci
m68k         randconfig-r2103-20261217    gcc-8.5.0  cocci
m68k         randconfig-r2106-20261217    gcc-13.5.0 cocci
m68k         randconfig-r2107-20261216    clang-19   cocci
m68k         randconfig-r2109-20261217    gcc-14.4.0 cocci
m68k         randconfig-r2300-20261216    gcc-12.5.0 sparse
m68k         randconfig-r2302-20261217    gcc-16.2.0 sparse
m68k         randconfig-r2305-20261216    gcc-12.5.0 sparse
m68k         randconfig-r2306-20261216    gcc-9.5.0  sparse
m68k         randconfig-r2311-20261218    gcc-11.5.0 sparse
m68k                   sun3x_defconfig    gcc-16.2.0
m68k                    virt_defconfig    clang-17
microblaze                alldefconfig    gcc-16.2.0
microblaze                 allnoconfig    gcc-16.2.0
microblaze                allyesconfig    gcc-16.2.0
microblaze                   defconfig    clang-22
microblaze               mmu_defconfig    gcc-16.2.0
microblaze    randconfig-2000-20261216    gcc-10.5.0
microblaze    randconfig-2000-20261217    gcc-8.5.0
microblaze    randconfig-2000-20261218    gcc-16.2.0
microblaze    randconfig-2001-20261216    gcc-10.5.0
microblaze    randconfig-2001-20261217    gcc-8.5.0
microblaze    randconfig-2001-20261218    gcc-16.2.0
microblaze    randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze    randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze   randconfig-r2104-20261216    gcc-8.5.0  cocci
microblaze   randconfig-r2106-20261216    gcc-8.5.0  cocci
microblaze   randconfig-r2108-20261218    gcc-8.5.0  cocci
microblaze   randconfig-r2109-20261217    gcc-8.5.0  cocci
microblaze   randconfig-r2111-20261216    gcc-8.5.0  cocci
microblaze   randconfig-r2111-20261217    gcc-13.5.0 cocci
microblaze   randconfig-r2300-20261217    clang-24   sparse
microblaze   randconfig-r2302-20261216    gcc-11.5.0 sparse
microblaze   randconfig-r2302-20261216    gcc-12.5.0 sparse
microblaze   randconfig-r2304-20261218    gcc-13.5.0 sparse
microblaze   randconfig-r2306-20261216    gcc-8.5.0  sparse
microblaze   randconfig-r2307-20261217    gcc-8.5.0  sparse
microblaze   randconfig-r2308-20261216    gcc-16.2.0 sparse
microblaze   randconfig-r2310-20261217    gcc-8.5.0  sparse
mips                      allmodconfig    gcc-16.2.0
mips                       allnoconfig    gcc-16.2.0
mips                      allyesconfig    gcc-16.2.0
mips                 bcm47xx_defconfig    gcc-16.2.0
mips                    ci20_defconfig    clang-24
mips                  cobalt_defconfig    clang-17
mips                  cobalt_defconfig    clang-24
mips              cu1830-neo_defconfig    clang-17
mips              cu1830-neo_defconfig    gcc-16.2.0
mips                  db1xxx_defconfig    gcc-16.2.0
mips         econet_en751221_defconfig    gcc-16.2.0
mips                    gcw0_defconfig    clang-24
mips                    ip22_defconfig    clang-19
mips                    ip22_defconfig    gcc-16.2.0
mips                    ip32_defconfig    gcc-16.2.0
mips                lemote2f_defconfig    clang-19
mips           maltasmvp_eva_defconfig    gcc-16.2.0
mips                    mtx1_defconfig    gcc-16.2.0
mips          randconfig-2000-20261216    clang-24
mips          randconfig-2000-20261217    gcc-9.5.0
mips          randconfig-2000-20261218    clang-24
mips          randconfig-2001-20261216    clang-24
mips          randconfig-2001-20261217    gcc-9.5.0
mips          randconfig-2001-20261218    clang-24
mips          randconfig-2002-20261216    clang-24
mips          randconfig-2002-20261217    gcc-9.5.0
mips          randconfig-2002-20261218    clang-24
mips          randconfig-2200-20261216    clang-23   smatch
mips          randconfig-2200-20261217    clang-24   smatch
mips          randconfig-2200-20261218    clang-21   smatch
mips         randconfig-r2100-20261217    clang-17   cocci
mips         randconfig-r2100-20261217    gcc-8.5.0  cocci
mips         randconfig-r2101-20261216    gcc-13.5.0 cocci
mips         randconfig-r2104-20261216    gcc-8.5.0  cocci
mips         randconfig-r2108-20261216    gcc-10.5.0 cocci
mips         randconfig-r2108-20261216    gcc-8.5.0  cocci
mips         randconfig-r2111-20261216    gcc-8.5.0  cocci
mips         randconfig-r2111-20261217    gcc-8.5.0  cocci
mips         randconfig-r2300-20261216    gcc-10.5.0 sparse
mips         randconfig-r2302-20261216    clang-24   sparse
mips         randconfig-r2304-20261216    gcc-8.5.0  sparse
mips         randconfig-r2305-20261216    gcc-11.5.0 sparse
mips         randconfig-r2305-20261217    clang-24   sparse
mips         randconfig-r2305-20261218    gcc-13.5.0 sparse
mips         randconfig-r2306-20261218    gcc-16.2.0 sparse
mips         randconfig-r2307-20261216    gcc-8.5.0  sparse
mips                rbtx49xx_defconfig    gcc-16.2.0
mips                   rm200_defconfig    clang-17
mips                    xway_defconfig    clang-24
nios2                     allmodconfig    clang-24
nios2                      allnoconfig    clang-19
nios2                        defconfig    clang-22
nios2         randconfig-2000-20261216    gcc-10.5.0
nios2         randconfig-2000-20261217    gcc-8.5.0
nios2         randconfig-2000-20261218    gcc-12.5.0
nios2         randconfig-2001-20261216    gcc-10.5.0
nios2         randconfig-2001-20261217    gcc-8.5.0
nios2         randconfig-2001-20261218    gcc-12.5.0
nios2         randconfig-2002-20261216    clang-24
nios2         randconfig-2002-20261217    clang-24
nios2         randconfig-2002-20261218    clang-24
nios2         randconfig-2003-20261216    clang-24
nios2         randconfig-2003-20261217    clang-24
nios2         randconfig-2003-20261218    clang-24
nios2         randconfig-2200-20261216    gcc-8.5.0  smatch
nios2         randconfig-2200-20261217    gcc-8.5.0  smatch
nios2         randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-r2102-20261216    gcc-8.5.0  cocci
nios2        randconfig-r2102-20261218    clang-24   cocci
nios2        randconfig-r2104-20261217    clang-17   cocci
nios2        randconfig-r2106-20261216    clang-23   cocci
nios2        randconfig-r2107-20261216    clang-23   cocci
nios2        randconfig-r2108-20261217    gcc-8.5.0  cocci
nios2        randconfig-r2301-20261216    gcc-14.4.0 sparse
nios2        randconfig-r2301-20261218    gcc-13.5.0 sparse
nios2        randconfig-r2303-20261218    gcc-13.5.0 sparse
nios2        randconfig-r2304-20261216    gcc-14.4.0 sparse
nios2        randconfig-r2305-20261217    clang-17   sparse
nios2        randconfig-r2307-20261217    gcc-10.5.0 sparse
nios2        randconfig-r2308-20261216    gcc-8.5.0  sparse
nios2        randconfig-r2309-20261216    gcc-8.5.0  sparse
nios2        randconfig-r2311-20261216    gcc-9.5.0  sparse
openrisc                  allmodconfig    clang-24
openrisc                   allnoconfig    clang-19
openrisc                     defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261216    clang-24
openrisc      randconfig-2000-20261217    gcc-9.5.0
openrisc      randconfig-2000-20261218    clang-24
openrisc      randconfig-2001-20261216    clang-24
openrisc      randconfig-2001-20261217    gcc-9.5.0
openrisc      randconfig-2001-20261218    clang-24
openrisc      randconfig-2002-20261216    clang-24
openrisc      randconfig-2002-20261217    gcc-9.5.0
openrisc      randconfig-2002-20261218    clang-24
openrisc      randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc      randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc      randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-r2100-20261216    gcc-14.4.0 cocci
openrisc     randconfig-r2101-20261218    clang-24   cocci
openrisc     randconfig-r2104-20261216    gcc-14.4.0 cocci
openrisc     randconfig-r2107-20261216    gcc-8.5.0  cocci
openrisc     randconfig-r2109-20261216    gcc-8.5.0  cocci
openrisc     randconfig-r2110-20261216    clang-19   cocci
openrisc     randconfig-r2110-20261218    gcc-8.5.0  cocci
openrisc     randconfig-r2300-20261217    gcc-16.2.0 sparse
openrisc     randconfig-r2301-20261217    clang-17   sparse
openrisc     randconfig-r2303-20261217    clang-24   sparse
openrisc     randconfig-r2306-20261216    gcc-15.3.0 sparse
openrisc     randconfig-r2306-20261216    gcc-9.5.0  sparse
openrisc     randconfig-r2306-20261217    gcc-8.5.0  sparse
openrisc     randconfig-r2307-20261217    gcc-8.5.0  sparse
openrisc     randconfig-r2309-20261217    gcc-12.5.0 sparse
openrisc     randconfig-r2310-20261216    gcc-16.2.0 sparse
openrisc     randconfig-r2311-20261216    gcc-9.5.0  sparse
parisc                    allmodconfig    gcc-16.2.0
parisc                     allnoconfig    clang-19
parisc                    allyesconfig    clang-24
parisc                       defconfig    gcc-16.2.0
parisc         generic-32bit_defconfig    clang-17
parisc        randconfig-2000-20261216    gcc-10.5.0
parisc        randconfig-2000-20261217    gcc-8.5.0
parisc        randconfig-2000-20261218    gcc-12.5.0
parisc        randconfig-2001-20261216    gcc-10.5.0
parisc        randconfig-2001-20261217    gcc-8.5.0
parisc        randconfig-2001-20261218    gcc-12.5.0
parisc        randconfig-2002-20261216    gcc-13.5.0
parisc        randconfig-2002-20261217    clang-24
parisc        randconfig-2002-20261218    clang-18
parisc        randconfig-2003-20261216    gcc-13.5.0
parisc        randconfig-2003-20261217    clang-24
parisc        randconfig-2003-20261218    clang-18
parisc        randconfig-2200-20261216    gcc-8.5.0  smatch
parisc        randconfig-2200-20261217    gcc-13.5.0 smatch
parisc        randconfig-2200-20261218    gcc-8.5.0  smatch
parisc       randconfig-r2100-20261216    gcc-13.5.0 cocci
parisc       randconfig-r2100-20261217    clang-23   cocci
parisc       randconfig-r2101-20261216    gcc-14.4.0 cocci
parisc       randconfig-r2102-20261217    gcc-16.2.0 cocci
parisc       randconfig-r2103-20261216    gcc-8.5.0  cocci
parisc       randconfig-r2103-20261217    gcc-10.5.0 cocci
parisc       randconfig-r2110-20261217    gcc-11.5.0 cocci
parisc       randconfig-r2300-20261216    gcc-11.5.0 sparse
parisc       randconfig-r2301-20261216    gcc-11.5.0 sparse
parisc       randconfig-r2304-20261217    clang-24   sparse
parisc       randconfig-r2306-20261216    gcc-8.5.0  sparse
parisc       randconfig-r2308-20261217    gcc-10.5.0 sparse
parisc       randconfig-r2309-20261216    gcc-9.5.0  sparse
parisc       randconfig-r2311-20261217    gcc-8.5.0  sparse
parisc64                  alldefconfig    gcc-16.2.0
parisc64                     defconfig    clang-22
powerpc              akebono_defconfig    clang-17
powerpc                   allmodconfig    gcc-16.2.0
powerpc                    allnoconfig    clang-19
powerpc               arches_defconfig    gcc-16.2.0
powerpc          canyonlands_defconfig    clang-24
powerpc               cm5200_defconfig    clang-17
powerpc                eiger_defconfig    clang-17
powerpc                 fsp2_defconfig    clang-24
powerpc             gamecube_defconfig    gcc-16.2.0
powerpc              kmeter1_defconfig    gcc-16.2.0
powerpc            lite5200b_defconfig    clang-17
powerpc               mgcoge_defconfig    clang-17
powerpc            motionpro_defconfig    gcc-16.2.0
powerpc              mpc5200_defconfig    gcc-16.2.0
powerpc          mpc836x_rdk_defconfig    clang-24
powerpc          mpc837x_rdb_defconfig    clang-17
powerpc           mpc885_ads_defconfig    clang-17
powerpc           mpc885_ads_defconfig    gcc-16.2.0
powerpc              powernv_defconfig    clang-24
powerpc              powernv_defconfig    gcc-16.2.0
powerpc               ppc6xx_defconfig    clang-24
powerpc       randconfig-2000-20261216    gcc-11.5.0
powerpc       randconfig-2000-20261217    clang-17
powerpc       randconfig-2000-20261218    gcc-8.5.0
powerpc       randconfig-2001-20261216    gcc-11.5.0
powerpc       randconfig-2001-20261217    clang-17
powerpc       randconfig-2001-20261218    gcc-8.5.0
powerpc       randconfig-2002-20261216    gcc-11.5.0
powerpc       randconfig-2002-20261217    clang-17
powerpc       randconfig-2002-20261218    gcc-8.5.0
powerpc       randconfig-2003-20261216    gcc-13.5.0
powerpc       randconfig-2003-20261217    clang-24
powerpc       randconfig-2003-20261218    clang-18
powerpc       randconfig-2004-20261216    gcc-13.5.0
powerpc       randconfig-2004-20261217    clang-24
powerpc       randconfig-2004-20261218    clang-18
powerpc       randconfig-2200-20261216    clang-24   smatch
powerpc       randconfig-2200-20261217    clang-21   smatch
powerpc       randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-r2103-20261216    clang-17   cocci
powerpc      randconfig-r2104-20261216    clang-20   cocci
powerpc      randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc      randconfig-r2107-20261216    gcc-8.5.0  cocci
powerpc      randconfig-r2109-20261216    clang-23   cocci
powerpc      randconfig-r2109-20261217    gcc-11.5.0 cocci
powerpc      randconfig-r2300-20261216    clang-23   sparse
powerpc      randconfig-r2300-20261216    gcc-11.5.0 sparse
powerpc      randconfig-r2303-20261216    clang-24   sparse
powerpc      randconfig-r2304-20261216    clang-24   sparse
powerpc      randconfig-r2306-20261218    gcc-11.5.0 sparse
powerpc      randconfig-r2307-20261216    gcc-8.5.0  sparse
powerpc      randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc      randconfig-r2309-20261218    gcc-16.2.0 sparse
powerpc      randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc      randconfig-r2311-20261216    gcc-8.5.0  sparse
powerpc             socrates_defconfig    gcc-16.2.0
powerpc              stx_gp3_defconfig    clang-17
powerpc              tqm5200_defconfig    gcc-16.2.0
powerpc              tqm8541_defconfig    clang-24
powerpc               tqm8xx_defconfig    clang-17
powerpc                 warp_defconfig    clang-24
powerpc64     randconfig-2000-20261216    gcc-11.5.0
powerpc64     randconfig-2000-20261217    clang-17
powerpc64     randconfig-2000-20261218    gcc-8.5.0
powerpc64     randconfig-2001-20261216    gcc-11.5.0
powerpc64     randconfig-2001-20261217    clang-17
powerpc64     randconfig-2001-20261218    gcc-8.5.0
powerpc64     randconfig-2002-20261216    gcc-11.5.0
powerpc64     randconfig-2002-20261217    clang-17
powerpc64     randconfig-2002-20261218    gcc-8.5.0
powerpc64     randconfig-2003-20261216    gcc-13.5.0
powerpc64     randconfig-2003-20261217    clang-24
powerpc64     randconfig-2003-20261218    clang-18
powerpc64     randconfig-2004-20261216    gcc-13.5.0
powerpc64     randconfig-2004-20261217    clang-24
powerpc64     randconfig-2004-20261218    clang-18
powerpc64     randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64     randconfig-2200-20261217    clang-17   smatch
powerpc64     randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-r2100-20261216    gcc-8.5.0  cocci
powerpc64    randconfig-r2101-20261216    gcc-8.5.0  cocci
powerpc64    randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2103-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2104-20261217    gcc-16.2.0 cocci
powerpc64    randconfig-r2105-20261217    clang-17   cocci
powerpc64    randconfig-r2109-20261217    gcc-13.5.0 cocci
powerpc64    randconfig-r2304-20261216    gcc-11.5.0 sparse
powerpc64    randconfig-r2305-20261217    gcc-16.2.0 sparse
powerpc64    randconfig-r2305-20261218    gcc-13.5.0 sparse
powerpc64    randconfig-r2307-20261216    gcc-15.3.0 sparse
powerpc64    randconfig-r2308-20261217    gcc-8.5.0  sparse
powerpc64    randconfig-r2309-20261217    gcc-8.5.0  sparse
powerpc64    randconfig-r2311-20261216    gcc-8.5.0  sparse
powerpc64    randconfig-r2311-20261217    gcc-10.5.0 sparse
riscv                     allmodconfig    clang-24
riscv                      allnoconfig    clang-19
riscv                     allyesconfig    clang-24
riscv                        defconfig    clang-17
riscv                        defconfig    gcc-16.2.0
riscv                        defconfig    gcc-16.2.0
riscv             nommu_k210_defconfig    clang-19
riscv         randconfig-2000-20261216    gcc-15.3.0
riscv         randconfig-2000-20261217    gcc-8.5.0
riscv         randconfig-2000-20261218    clang-17
riscv         randconfig-2001-20261216    gcc-15.3.0
riscv         randconfig-2001-20261217    gcc-8.5.0
riscv         randconfig-2001-20261218    clang-17
riscv         randconfig-2002-20261216    gcc-15.3.0
riscv         randconfig-2002-20261217    gcc-8.5.0
riscv         randconfig-2002-20261218    clang-17
riscv         randconfig-2003-20261216    gcc-15.3.0
riscv         randconfig-2003-20261217    gcc-8.5.0
riscv         randconfig-2003-20261218    clang-17
riscv         randconfig-2004-20261216    gcc-15.3.0
riscv         randconfig-2004-20261217    gcc-8.5.0
riscv         randconfig-2004-20261218    clang-17
riscv         randconfig-2005-20261216    gcc-15.3.0
riscv         randconfig-2005-20261217    gcc-8.5.0
riscv         randconfig-2005-20261218    clang-17
riscv         randconfig-2006-20261216    gcc-8.5.0
riscv         randconfig-2006-20261217    clang-21
riscv         randconfig-2006-20261218    gcc-9.5.0
riscv         randconfig-2007-20261216    gcc-8.5.0
riscv         randconfig-2007-20261217    clang-21
riscv         randconfig-2007-20261218    gcc-9.5.0
riscv         randconfig-2200-20261216    gcc-8.5.0  smatch
riscv         randconfig-2200-20261217    clang-21   smatch
riscv         randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-r2101-20261216    clang-17   cocci
riscv        randconfig-r2101-20261216    clang-24   cocci
riscv        randconfig-r2102-20261216    gcc-8.5.0  cocci
riscv        randconfig-r2104-20261217    gcc-8.5.0  cocci
riscv        randconfig-r2105-20261216    gcc-14.4.0 cocci
riscv        randconfig-r2108-20261216    clang-19   cocci
riscv        randconfig-r2111-20261216    gcc-10.5.0 cocci
riscv        randconfig-r2111-20261217    clang-23   cocci
riscv        randconfig-r2300-20261218    gcc-13.5.0 sparse
riscv        randconfig-r2301-20261216    gcc-11.5.0 sparse
riscv        randconfig-r2302-20261218    gcc-13.5.0 sparse
riscv        randconfig-r2304-20261217    clang-17   sparse
riscv        randconfig-r2305-20261216    clang-24   sparse
riscv        randconfig-r2307-20261216    gcc-8.5.0  sparse
riscv        randconfig-r2307-20261216    gcc-9.5.0  sparse
riscv        randconfig-r2309-20261216    gcc-16.2.0 sparse
s390                      allmodconfig    clang-24
s390                       allnoconfig    clang-19
s390                      allyesconfig    gcc-16.2.0
s390                         defconfig    clang-17
s390                         defconfig    gcc-16.2.0
s390          randconfig-2000-20261216    clang-20
s390          randconfig-2000-20261217    gcc-8.5.0
s390          randconfig-2000-20261218    clang-24
s390          randconfig-2001-20261216    clang-20
s390          randconfig-2001-20261217    gcc-8.5.0
s390          randconfig-2001-20261218    clang-24
s390          randconfig-2002-20261216    clang-20
s390          randconfig-2002-20261217    gcc-8.5.0
s390          randconfig-2002-20261218    clang-24
s390          randconfig-2003-20261216    clang-20
s390          randconfig-2003-20261217    gcc-8.5.0
s390          randconfig-2003-20261218    clang-24
s390          randconfig-2004-20261216    clang-20
s390          randconfig-2004-20261217    gcc-8.5.0
s390          randconfig-2004-20261218    clang-24
s390          randconfig-2005-20261216    clang-20
s390          randconfig-2005-20261217    gcc-8.5.0
s390          randconfig-2005-20261218    clang-24
s390          randconfig-2006-20261216    gcc-8.5.0
s390          randconfig-2006-20261217    clang-21
s390          randconfig-2006-20261218    gcc-9.5.0
s390          randconfig-2007-20261216    gcc-8.5.0
s390          randconfig-2007-20261217    clang-21
s390          randconfig-2007-20261218    gcc-9.5.0
s390          randconfig-2200-20261216    gcc-11.5.0 smatch
s390          randconfig-2200-20261217    gcc-10.5.0 smatch
s390          randconfig-2200-20261218    clang-17   smatch
s390         randconfig-r2100-20261216    clang-20   cocci
s390         randconfig-r2102-20261217    clang-23   cocci
s390         randconfig-r2105-20261216    gcc-8.5.0  cocci
s390         randconfig-r2110-20261216    gcc-8.5.0  cocci
s390         randconfig-r2111-20261217    gcc-10.5.0 cocci
s390         randconfig-r2300-20261216    clang-24   sparse
s390         randconfig-r2303-20261216    gcc-11.5.0 sparse
s390         randconfig-r2303-20261217    clang-24   sparse
s390         randconfig-r2304-20261218    gcc-13.5.0 sparse
s390         randconfig-r2308-20261216    gcc-16.2.0 sparse
s390         randconfig-r2308-20261216    gcc-8.5.0  sparse
s390         randconfig-r2309-20261217    gcc-8.5.0  sparse
sh                        allmodconfig    gcc-16.2.0
sh                         allnoconfig    clang-19
sh                        allyesconfig    clang-24
sh                  ap325rxa_defconfig    clang-24
sh                           defconfig    gcc-14
sh                 dreamcast_defconfig    clang-24
sh                 edosk7705_defconfig    gcc-16.2.0
sh                 edosk7760_defconfig    clang-17
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh                   kfr2r09_defconfig    clang-17
sh                   kfr2r09_defconfig    gcc-16.2.0
sh                   landisk_defconfig    clang-17
sh                   lboxre2_defconfig    gcc-16.2.0
sh                     migor_defconfig    clang-24
sh                   r7780mp_defconfig    clang-17
sh                   r7785rp_defconfig    gcc-16.2.0
sh            randconfig-2000-20261216    gcc-16.2.0
sh            randconfig-2000-20261217    gcc-9.5.0
sh            randconfig-2000-20261218    gcc-10.5.0
sh            randconfig-2001-20261216    gcc-16.2.0
sh            randconfig-2001-20261217    gcc-9.5.0
sh            randconfig-2001-20261218    gcc-10.5.0
sh            randconfig-2002-20261216    gcc-16.2.0
sh            randconfig-2002-20261217    gcc-9.5.0
sh            randconfig-2002-20261218    gcc-10.5.0
sh            randconfig-2003-20261216    gcc-16.2.0
sh            randconfig-2003-20261217    gcc-9.5.0
sh            randconfig-2003-20261218    gcc-10.5.0
sh            randconfig-2004-20261216    gcc-16.2.0
sh            randconfig-2004-20261217    gcc-9.5.0
sh            randconfig-2004-20261218    gcc-10.5.0
sh            randconfig-2005-20261216    gcc-16.2.0
sh            randconfig-2005-20261217    gcc-9.5.0
sh            randconfig-2005-20261218    gcc-10.5.0
sh            randconfig-2006-20261216    gcc-8.5.0
sh            randconfig-2006-20261217    clang-21
sh            randconfig-2006-20261218    gcc-9.5.0
sh            randconfig-2007-20261216    gcc-8.5.0
sh            randconfig-2007-20261217    clang-21
sh            randconfig-2007-20261218    gcc-9.5.0
sh            randconfig-2200-20261216    gcc-10.5.0 smatch
sh            randconfig-2200-20261217    gcc-16.2.0 smatch
sh            randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-r2103-20261216    gcc-14.4.0 cocci
sh           randconfig-r2104-20261216    gcc-9.5.0  cocci
sh           randconfig-r2105-20261216    clang-17   cocci
sh           randconfig-r2105-20261218    clang-24   cocci
sh           randconfig-r2106-20261216    gcc-10.5.0 cocci
sh           randconfig-r2106-20261217    clang-23   cocci
sh           randconfig-r2108-20261217    gcc-16.2.0 cocci
sh           randconfig-r2110-20261216    gcc-10.5.0 cocci
sh           randconfig-r2300-20261216    gcc-8.5.0  sparse
sh           randconfig-r2302-20261216    gcc-10.5.0 sparse
sh           randconfig-r2303-20261216    gcc-14     sparse
sh           randconfig-r2305-20261216    clang-23   sparse
sh           randconfig-r2307-20261216    gcc-16.2.0 sparse
sh           randconfig-r2309-20261216    gcc-8.5.0  sparse
sh                   rsk7264_defconfig    gcc-16.2.0
sh               rts7751r2d1_defconfig    clang-24
sh                    se7751_defconfig    gcc-16.2.0
sh                    se7780_defconfig    gcc-16.2.0
sh                    sh2007_defconfig    gcc-16.2.0
sh                 sh7757lcr_defconfig    gcc-16.2.0
sh                      shx3_defconfig    gcc-16.2.0
sparc                      allnoconfig    clang-19
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-2000-20261216    clang-24
sparc         randconfig-2000-20261217    clang-24
sparc         randconfig-2000-20261218    clang-22
sparc         randconfig-2001-20261216    clang-24
sparc         randconfig-2001-20261217    clang-24
sparc         randconfig-2001-20261218    clang-22
sparc         randconfig-2002-20261216    clang-24
sparc         randconfig-2002-20261217    gcc-14
sparc         randconfig-2002-20261218    clang-17
sparc         randconfig-2003-20261216    clang-24
sparc         randconfig-2003-20261217    gcc-14
sparc         randconfig-2003-20261218    clang-17
sparc         randconfig-2200-20261216    gcc-16.2.0 smatch
sparc         randconfig-2200-20261217    gcc-11.5.0 smatch
sparc         randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-r2102-20261216    clang-20   cocci
sparc        randconfig-r2102-20261216    gcc-13.5.0 cocci
sparc        randconfig-r2103-20261216    gcc-9.5.0  cocci
sparc        randconfig-r2103-20261217    clang-23   cocci
sparc        randconfig-r2107-20261216    clang-24   cocci
sparc        randconfig-r2107-20261217    gcc-13.5.0 cocci
sparc        randconfig-r2109-20261216    gcc-8.5.0  cocci
sparc        randconfig-r2110-20261217    gcc-14.4.0 cocci
sparc        randconfig-r2111-20261216    clang-24   cocci
sparc        randconfig-r2300-20261216    gcc-14.4.0 sparse
sparc        randconfig-r2300-20261218    gcc-13.5.0 sparse
sparc        randconfig-r2301-20261216    gcc-12.5.0 sparse
sparc        randconfig-r2302-20261216    clang-23   sparse
sparc        randconfig-r2304-20261216    clang-23   sparse
sparc        randconfig-r2304-20261216    gcc-11.5.0 sparse
sparc        randconfig-r2304-20261217    clang-24   sparse
sparc        randconfig-r2307-20261216    gcc-16.2.0 sparse
sparc        randconfig-r2310-20261216    gcc-8.5.0  sparse
sparc        randconfig-r2310-20261217    gcc-8.5.0  sparse
sparc        randconfig-r2311-20261216    gcc-15.3.0 sparse
sparc                sparc32_defconfig    clang-17
sparc64                   allmodconfig    clang-24
sparc64                      defconfig    gcc-14
sparc64       randconfig-2000-20261216    clang-24
sparc64       randconfig-2000-20261217    clang-24
sparc64       randconfig-2000-20261218    clang-22
sparc64       randconfig-2001-20261216    clang-24
sparc64       randconfig-2001-20261217    clang-24
sparc64       randconfig-2001-20261218    clang-22
sparc64       randconfig-2002-20261216    clang-24
sparc64       randconfig-2002-20261217    gcc-14
sparc64       randconfig-2002-20261218    clang-17
sparc64       randconfig-2003-20261216    clang-24
sparc64       randconfig-2003-20261217    gcc-14
sparc64       randconfig-2003-20261218    clang-17
sparc64       randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64       randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64       randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-r2100-20261216    clang-17   cocci
sparc64      randconfig-r2102-20261216    clang-24   cocci
sparc64      randconfig-r2105-20261217    gcc-16.2.0 cocci
sparc64      randconfig-r2106-20261217    clang-23   cocci
sparc64      randconfig-r2108-20261216    clang-24   cocci
sparc64      randconfig-r2108-20261217    gcc-13.5.0 cocci
sparc64      randconfig-r2109-20261217    gcc-10.5.0 cocci
sparc64      randconfig-r2111-20261217    gcc-11.5.0 cocci
sparc64      randconfig-r2300-20261217    clang-24   sparse
sparc64      randconfig-r2301-20261217    clang-24   sparse
sparc64      randconfig-r2303-20261216    gcc-10.5.0 sparse
sparc64      randconfig-r2303-20261216    gcc-12.5.0 sparse
sparc64      randconfig-r2303-20261216    gcc-14.4.0 sparse
sparc64      randconfig-r2304-20261216    gcc-12.5.0 sparse
sparc64      randconfig-r2304-20261217    gcc-16.2.0 sparse
sparc64      randconfig-r2309-20261216    gcc-15.3.0 sparse
sparc64      randconfig-r2311-20261218    gcc-16.2.0 sparse
um                        allmodconfig    clang-24
um                         allnoconfig    clang-19
um                        allyesconfig    gcc-16.2.0
um                           defconfig    gcc-14
um                      i386_defconfig    gcc-14
um            randconfig-2000-20261216    clang-24
um            randconfig-2000-20261217    clang-24
um            randconfig-2000-20261218    clang-22
um            randconfig-2001-20261216    clang-24
um            randconfig-2001-20261217    clang-24
um            randconfig-2001-20261218    clang-22
um            randconfig-2002-20261216    clang-24
um            randconfig-2002-20261217    gcc-14
um            randconfig-2002-20261218    clang-17
um            randconfig-2003-20261216    clang-24
um            randconfig-2003-20261217    gcc-14
um            randconfig-2003-20261218    clang-17
um            randconfig-2200-20261216    clang-24   smatch
um            randconfig-2200-20261217    gcc-14     smatch
um            randconfig-2200-20261218    clang-17   smatch
um           randconfig-r2100-20261216    gcc-9.5.0  cocci
um           randconfig-r2102-20261217    clang-17   cocci
um           randconfig-r2103-20261216    gcc-13.5.0 cocci
um           randconfig-r2104-20261216    gcc-8.5.0  cocci
um           randconfig-r2104-20261217    gcc-10.5.0 cocci
um           randconfig-r2105-20261216    clang-20   cocci
um           randconfig-r2107-20261217    clang-23   cocci
um           randconfig-r2107-20261217    gcc-11.5.0 cocci
um           randconfig-r2107-20261217    gcc-16.2.0 cocci
um           randconfig-r2109-20261217    clang-23   cocci
um           randconfig-r2110-20261217    clang-23   cocci
um           randconfig-r2110-20261217    gcc-8.5.0  cocci
um           randconfig-r2300-20261216    gcc-14     sparse
um           randconfig-r2300-20261217    clang-24   sparse
um           randconfig-r2301-20261217    clang-24   sparse
um           randconfig-r2302-20261217    clang-24   sparse
um           randconfig-r2302-20261218    gcc-13.5.0 sparse
um           randconfig-r2306-20261216    gcc-16.2.0 sparse
um           randconfig-r2311-20261216    gcc-16.2.0 sparse
um                    x86_64_defconfig    gcc-14
um                    x86_64_defconfig    gcc-16.2.0
x86_64                     allnoconfig    clang-19
x86_64                       defconfig    gcc-14
x86_64                           kexec    clang-23
x86_64        randconfig-1000-20261217    gcc-14
x86_64        randconfig-1001-20261217    gcc-14
x86_64        randconfig-1002-20261217    gcc-14
x86_64        randconfig-1003-20261217    gcc-14
x86_64        randconfig-2000-20261216    gcc-14
x86_64        randconfig-2000-20261217    clang-23
x86_64        randconfig-2001-20261216    gcc-14
x86_64        randconfig-2001-20261217    clang-23
x86_64        randconfig-2002-20261216    gcc-14
x86_64        randconfig-2002-20261217    clang-23
x86_64        randconfig-2003-20261216    gcc-14
x86_64        randconfig-2003-20261217    clang-23
x86_64        randconfig-2004-20261216    gcc-14
x86_64        randconfig-2004-20261217    clang-23
x86_64        randconfig-2005-20261216    gcc-14
x86_64        randconfig-2005-20261217    clang-23
x86_64        randconfig-2006-20261216    clang-23
x86_64        randconfig-2006-20261217    gcc-14
x86_64        randconfig-2006-20261218    gcc-14
x86_64        randconfig-2007-20261216    clang-23
x86_64        randconfig-2007-20261217    gcc-14
x86_64        randconfig-2007-20261218    gcc-14
x86_64        randconfig-2008-20261216    clang-23
x86_64        randconfig-2008-20261217    gcc-14
x86_64        randconfig-2008-20261218    gcc-14
x86_64        randconfig-2009-20261216    clang-23
x86_64        randconfig-2009-20261217    gcc-14
x86_64        randconfig-2009-20261218    gcc-14
x86_64        randconfig-2010-20261216    clang-23
x86_64        randconfig-2010-20261217    gcc-14
x86_64        randconfig-2010-20261218    gcc-14
x86_64        randconfig-2011-20261216    clang-23
x86_64        randconfig-2011-20261217    gcc-14
x86_64        randconfig-2011-20261218    gcc-14
x86_64        randconfig-2100-20261216    gcc-13     cocci
x86_64        randconfig-2100-20261217    gcc-12     cocci
x86_64        randconfig-2100-20261218    clang-23   cocci
x86_64        randconfig-2101-20261216    gcc-13     cocci
x86_64        randconfig-2101-20261217    gcc-12     cocci
x86_64        randconfig-2101-20261218    clang-23   cocci
x86_64        randconfig-2102-20261216    gcc-13     cocci
x86_64        randconfig-2102-20261217    gcc-12     cocci
x86_64        randconfig-2102-20261218    clang-23   cocci
x86_64        randconfig-2103-20261216    gcc-13     cocci
x86_64        randconfig-2103-20261217    gcc-12     cocci
x86_64        randconfig-2103-20261218    clang-23   cocci
x86_64        randconfig-2104-20261216    gcc-13     cocci
x86_64        randconfig-2104-20261217    gcc-12     cocci
x86_64        randconfig-2104-20261218    clang-23   cocci
x86_64        randconfig-2105-20261216    gcc-13     cocci
x86_64        randconfig-2105-20261217    gcc-12     cocci
x86_64        randconfig-2105-20261218    clang-23   cocci
x86_64        randconfig-2200-20261216    clang-23   smatch
x86_64        randconfig-2200-20261217    clang-23   smatch
x86_64        randconfig-2200-20261218    clang-23   smatch
x86_64        randconfig-2300-20261216    gcc-14     sparse
x86_64        randconfig-2300-20261217    gcc-14     sparse
x86_64        randconfig-2301-20261216    gcc-14     sparse
x86_64        randconfig-2301-20261217    gcc-14     sparse
x86_64        randconfig-2302-20261216    gcc-14     sparse
x86_64        randconfig-2302-20261217    gcc-14     sparse
x86_64       randconfig-r2100-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2101-20261216    gcc-8.5.0  cocci
x86_64       randconfig-r2104-20261216    clang-17   cocci
x86_64       randconfig-r2105-20261216    gcc-13.5.0 cocci
x86_64       randconfig-r2105-20261217    clang-23   cocci
x86_64       randconfig-r2107-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2108-20261216    gcc-8.5.0  cocci
x86_64       randconfig-r2108-20261217    gcc-14.4.0 cocci
x86_64       randconfig-r2109-20261216    clang-19   cocci
x86_64       randconfig-r2110-20261216    clang-23   cocci
x86_64       randconfig-r2111-20261216    clang-23   cocci
x86_64       randconfig-r2111-20261217    clang-23   cocci
x86_64       randconfig-r2111-20261217    gcc-16.2.0 cocci
x86_64       randconfig-r2111-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2302-20261216    gcc-8.5.0  sparse
x86_64       randconfig-r2303-20261216    clang-23   sparse
x86_64       randconfig-r2304-20261216    gcc-14     sparse
x86_64       randconfig-r2308-20261216    gcc-9.5.0  sparse
x86_64       randconfig-r2310-20261216    gcc-8.5.0  sparse
x86_64       randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                        rhel-9.4    clang-23
x86_64                    rhel-9.4-bpf    clang-23
x86_64                   rhel-9.4-func    clang-23
x86_64             rhel-9.4-kselftests    clang-23
x86_64                  rhel-9.4-kunit    clang-23
x86_64                    rhel-9.4-ltp    clang-23
x86_64                   rhel-9.4-rust    clang-23
xtensa                    alldefconfig    clang-24
xtensa                     allnoconfig    clang-19
xtensa                    allyesconfig    clang-24
xtensa           audio_kc705_defconfig    clang-19
xtensa           audio_kc705_defconfig    gcc-16.2.0
xtensa                common_defconfig    gcc-16.2.0
xtensa                   iss_defconfig    clang-24
xtensa        randconfig-2000-20261216    gcc-12.5.0
xtensa        randconfig-2000-20261217    gcc-13.5.0
xtensa        randconfig-2000-20261218    gcc-16.2.0
xtensa        randconfig-2001-20261216    gcc-12.5.0
xtensa        randconfig-2001-20261217    gcc-13.5.0
xtensa        randconfig-2001-20261218    gcc-16.2.0
xtensa        randconfig-2002-20261216    clang-24
xtensa        randconfig-2002-20261217    gcc-14
xtensa        randconfig-2002-20261218    clang-17
xtensa        randconfig-2003-20261216    clang-24
xtensa        randconfig-2003-20261217    gcc-14
xtensa        randconfig-2003-20261218    clang-17
xtensa        randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa        randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa        randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-r2102-20261216    gcc-8.5.0  cocci
xtensa       randconfig-r2105-20261216    gcc-8.5.0  cocci
xtensa       randconfig-r2106-20261216    gcc-8.5.0  cocci
xtensa       randconfig-r2108-20261216    clang-23   cocci
xtensa       randconfig-r2301-20261216    gcc-14     sparse
xtensa       randconfig-r2305-20261216    gcc-11.5.0 sparse
xtensa       randconfig-r2305-20261216    gcc-14     sparse
xtensa       randconfig-r2308-20261217    gcc-8.5.0  sparse
xtensa                  virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

