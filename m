Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D400606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 08:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fww+AnkJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlQPk4JkRz2yfR;
	Thu, 10 Dec 2026 19:10:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796890250;
	cv=none; b=jOPt2zfKQ+wgIdonrzWNuFE8Hvv37p3hzRZWoP3eO9z1cOYyPrDV22bu6KDuOuyIwwU/Dl9C4DI8Pj0Bw8rfrxMO9JPsWuIH4JgDc13B3YvbyJguiIxSdw4A2+OfhO0OdN2HYAWEIftPd1JrY+qSZNwImYsdr7IWALaVBJiTT85z54RzlDuydSCtoua+iWK3TilL9iGaM9eT4VJ6PDzTiZ4KTfnu9A+s1nCCm4IbtQU0DXQ4niPQG3fE/1/ctTNTB866r3dxlqiVygMebtD7GCiDRofwId1sg3Oa4Ip7QnotvXU2+IFoLA1/lPM40XgQVbz4I68ebn2Ue75nveMxMg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796890250; c=relaxed/relaxed;
	bh=d0tPodXUfVg+ptm7L29zPJlx1ou/BDa2xD6kIIMw7PE=;
	h=Date:From:To:Cc:Subject:Message-ID; b=M2+beltFcBr3BxO4vw1DxHWX/CohvKLDvlQUlxFJ+absEZMDxBY7tjDAYPI7nyu8VHJjkRu9vQ3C5QvRy+vPEjucLDcaGEZcC4oLYCEgKKwvV9x5LRcP2BCycw5TKx6+FF9KHgPkGg08SOBO/6vG0rPBNbFz01YlClFJ/mdgGUC9njBXjSCL9KjQsi1Nv6v4dByPYlM7MZF+GsEtXoqaL0p7ol4V3AkVuLOIP0c2RzPyJrNTiN8A2Gs5NyRd5G1cU3M4UWwtSCDvha7sn0LRxndpzV2ZTqFFpHRMSxNX9OjAgzCbAMYE5l+0W00H3M0OK5yzUCNz3ckZPH/TkArBxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fww+AnkJ; dkim-atps=neutral; spf=pass (client-ip=198.175.65.10; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fww+AnkJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=198.175.65.10; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlQPf01zbz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 19:10:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796890246; x=1828426246;
  h=date:from:to:cc:subject:message-id;
  bh=d0tPodXUfVg+ptm7L29zPJlx1ou/BDa2xD6kIIMw7PE=;
  b=Fww+AnkJHrldYlazw+2UUkIXn8zlPa9fANmSNULEctDkLllzJdae16g/
   eWPR43FaHGMYxBhFdKA9Xjj3bC4IMLDmf2TzSPdAE/8uKglJMtkL4UJnJ
   Ye58ba0WnFh9g6qJ3M7zhMgsjHHpXRowsb2hkzhkPqHPobXAulQpENVTA
   44Ln4Mk2dT9fxQPCzdA68jGAHHdZxWmGtFgw/R+CjzO3YwX6f+GgKEg9j
   jEMr/j/XX8Ljx+iqXfhbJ8JeJMcl5gJWeM/XEU0Mi7FL4v4jPoRH5uU0T
   eBBT1E0QOBWL37Eou+GKRSWuECJ0cT/clpo4UOAnZtJm3jDnbUdlErw5a
   A==;
X-CSE-ConnectionGUID: odKz6gaqRDuViXDf75N6yw==
X-CSE-MsgGUID: J1+hYFxGS6audXmim7IEjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5821964"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5821964"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:10:41 -0800
X-CSE-ConnectionGUID: Rz0cCOQ1QLu+nvYq4IMpdQ==
X-CSE-MsgGUID: 6E5u6CaVR4+ggnPKm7sv3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15722572"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 10 Dec 2026 00:10:39 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbZEb-000000005CZ-0EMa;
	Thu, 10 Dec 2026 08:10:37 +0000
Date: Thu, 10 Dec 2026 16:10:20 +0800
From: kernel test robot <lkp@intel.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [powerpc:merge] BUILD SUCCESS
 3097b15673c1087c7a29518dbab5326dbf229168
Message-ID: <20261210161020.Vydf3vl3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git merge
branch HEAD: 3097b15673c1087c7a29518dbab5326dbf229168  Automatic merge of 'next' into merge (2026-12-09 17:07)

elapsed time: 1103m

configs tested: 743
configs skipped: 31

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
alpha                randconfig-r2102-20261209    gcc-16.2.0 cocci
alpha                randconfig-r2102-20261209    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261209    gcc-16.2.0 cocci
alpha                randconfig-r2300-20261209    gcc-15.3.0 sparse
alpha                randconfig-r2302-20261209    gcc-15.3.0 sparse
alpha                randconfig-r2304-20261209    clang-24   sparse
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                         nsimosci_defconfig    gcc-14
arc                  nsimosci_hs_smp_defconfig    gcc-14
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                   randconfig-2200-20261210    gcc-12.5.0 smatch
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2105-20261209    gcc-8.5.0  cocci
arc                  randconfig-r2106-20261209    clang-17   cocci
arc                  randconfig-r2109-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2301-20261210    gcc-13.5.0 sparse
arc                  randconfig-r2303-20261210    gcc-13.5.0 sparse
arc                  randconfig-r2304-20261209    gcc-13.5.0 sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                          axm55xx_defconfig    gcc-16.2.0
arm                           collie_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                           exynos_defconfig    gcc-11.5.0
arm                         mvebu_v7_defconfig    gcc-11.5.0
arm                         neponset_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261209    clang-17
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2001-20261209    clang-17
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2002-20261209    clang-17
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                  randconfig-r2100-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2103-20261210    gcc-8.5.0  cocci
arm                  randconfig-r2104-20261209    gcc-16.2.0 cocci
arm                  randconfig-r2105-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2107-20261209    clang-19   cocci
arm                  randconfig-r2108-20261209    clang-17   cocci
arm                  randconfig-r2108-20261209    clang-19   cocci
arm                  randconfig-r2108-20261209    gcc-16.2.0 cocci
arm                  randconfig-r2109-20261209    clang-19   cocci
arm                  randconfig-r2310-20261209    gcc-10.5.0 sparse
arm                  randconfig-r2311-20261209    gcc-14     sparse
arm                            u8500_defconfig    gcc-16.2.0
arm                        versatile_defconfig    gcc-16.2.0
arm                         vexpress_defconfig    gcc-16.2.0
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261209    clang-17
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2001-20261209    clang-17
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2002-20261209    clang-17
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
arm64                randconfig-r2107-20261209    gcc-9.5.0  cocci
arm64                randconfig-r2107-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2110-20261209    clang-17   cocci
arm64                randconfig-r2110-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2111-20261210    gcc-8.5.0  cocci
arm64                randconfig-r2306-20261209    gcc-10.5.0 sparse
arm64                randconfig-r2306-20261209    gcc-14     sparse
arm64                randconfig-r2309-20261209    gcc-14     sparse
arm64                randconfig-r2310-20261210    gcc-9.5.0  sparse
arm64                randconfig-r2311-20261209    gcc-14     sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                  randconfig-2200-20261210    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2106-20261210    gcc-11.5.0 cocci
csky                 randconfig-r2107-20261209    clang-17   cocci
csky                 randconfig-r2108-20261209    gcc-15.3.0 cocci
csky                 randconfig-r2109-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2111-20261209    clang-19   cocci
csky                 randconfig-r2111-20261209    gcc-14.4.0 cocci
csky                 randconfig-r2302-20261210    gcc-13.5.0 sparse
csky                 randconfig-r2306-20261210    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon               randconfig-2200-20261210    clang-24   smatch
hexagon              randconfig-r2100-20261209    gcc-16.2.0 cocci
hexagon              randconfig-r2101-20261209    clang-24   cocci
hexagon              randconfig-r2104-20261209    clang-22   cocci
hexagon              randconfig-r2106-20261209    gcc-10.5.0 cocci
hexagon              randconfig-r2305-20261209    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261209    clang-23   cocci
i386                  randconfig-2100-20261210    gcc-14     cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261209    clang-23   cocci
i386                  randconfig-2101-20261210    gcc-14     cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261209    clang-23   cocci
i386                  randconfig-2102-20261210    gcc-14     cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261209    clang-23   cocci
i386                  randconfig-2103-20261210    gcc-14     cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261209    clang-23   cocci
i386                  randconfig-2104-20261210    gcc-14     cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261209    clang-23   cocci
i386                  randconfig-2105-20261210    gcc-14     cocci
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2300-20261209    clang-23   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-23   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                  randconfig-2302-20261209    clang-23   sparse
i386                 randconfig-r2101-20261209    clang-22   cocci
i386                 randconfig-r2101-20261209    gcc-8.5.0  cocci
i386                 randconfig-r2102-20261209    gcc-14     cocci
i386                 randconfig-r2103-20261209    gcc-14     cocci
i386                 randconfig-r2105-20261209    gcc-16.2.0 cocci
i386                 randconfig-r2106-20261210    gcc-8.5.0  cocci
i386                 randconfig-r2108-20261210    gcc-11.5.0 cocci
i386                 randconfig-r2110-20261209    gcc-10.5.0 cocci
i386                 randconfig-r2300-20261209    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261209    clang-18
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261209    clang-18
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch            randconfig-r2101-20261209    gcc-14     cocci
loongarch            randconfig-r2101-20261209    gcc-8.5.0  cocci
loongarch            randconfig-r2101-20261210    gcc-8.5.0  cocci
loongarch            randconfig-r2103-20261209    clang-24   cocci
loongarch            randconfig-r2106-20261209    clang-19   cocci
loongarch            randconfig-r2106-20261209    gcc-14.4.0 cocci
loongarch            randconfig-r2109-20261209    gcc-14.4.0 cocci
loongarch            randconfig-r2111-20261209    gcc-15.3.0 cocci
loongarch            randconfig-r2111-20261209    gcc-9.5.0  cocci
loongarch            randconfig-r2300-20261209    gcc-15.3.0 sparse
loongarch            randconfig-r2300-20261210    gcc-13.5.0 sparse
loongarch            randconfig-r2301-20261209    gcc-15.3.0 sparse
loongarch            randconfig-r2302-20261209    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    gcc-16.2.0
m68k                          amcore_defconfig    gcc-16.2.0
m68k                           atari_defconfig    gcc-11.5.0
m68k                                 defconfig    clang-24
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                             q40_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261210    gcc-13.5.0 smatch
m68k                 randconfig-r2100-20261210    gcc-9.5.0  cocci
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2107-20261209    gcc-14.4.0 cocci
m68k                 randconfig-r2107-20261209    gcc-8.5.0  cocci
m68k                 randconfig-r2109-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2110-20261209    gcc-9.5.0  cocci
m68k                 randconfig-r2111-20261209    gcc-16.2.0 cocci
m68k                 randconfig-r2301-20261209    gcc-13.5.0 sparse
m68k                 randconfig-r2305-20261209    gcc-13.5.0 sparse
m68k                 randconfig-r2307-20261209    gcc-14     sparse
m68k                            sun3_defconfig    gcc-11.5.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze           randconfig-r2104-20261209    gcc-8.5.0  cocci
microblaze           randconfig-r2107-20261209    gcc-10.5.0 cocci
microblaze           randconfig-r2305-20261209    gcc-15.3.0 sparse
microblaze           randconfig-r2308-20261209    gcc-14     sparse
microblaze           randconfig-r2309-20261209    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                          bigsur_defconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                           eyeq6_defconfig    gcc-11.5.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                            mtx1_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-11.5.0
mips                         qi_lb60_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2000-20261210    gcc-8.5.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2200-20261209    clang-17   smatch
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                 randconfig-r2100-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2101-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2103-20261209    gcc-16.2.0 cocci
mips                 randconfig-r2109-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2302-20261209    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261209    gcc-14     sparse
mips                 randconfig-r2309-20261209    gcc-14     sparse
mips                 randconfig-r2310-20261209    gcc-14     sparse
mips                            rs90_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261209    clang-18
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261209    clang-18
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                randconfig-r2100-20261209    gcc-14     cocci
nios2                randconfig-r2100-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2100-20261210    gcc-8.5.0  cocci
nios2                randconfig-r2103-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2                randconfig-r2106-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2107-20261209    gcc-16.2.0 cocci
nios2                randconfig-r2311-20261209    gcc-10.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                     or1ksim_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261209    gcc-16.2.0 cocci
openrisc             randconfig-r2102-20261210    gcc-8.5.0  cocci
openrisc             randconfig-r2104-20261209    gcc-16.2.0 cocci
openrisc             randconfig-r2106-20261209    gcc-9.5.0  cocci
openrisc             randconfig-r2110-20261209    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261210    gcc-11.5.0 cocci
openrisc             randconfig-r2302-20261209    clang-24   sparse
openrisc             randconfig-r2309-20261209    gcc-14     sparse
openrisc                  simple_smp_defconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-18
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2001-20261209    clang-18
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc               randconfig-r2100-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2102-20261210    gcc-9.5.0  cocci
parisc               randconfig-r2104-20261209    gcc-14     cocci
parisc               randconfig-r2104-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2301-20261209    gcc-15.3.0 sparse
parisc               randconfig-r2311-20261210    gcc-9.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                    bluestone_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                        eiger_defconfig    gcc-16.2.0
powerpc                       ep88xc_defconfig    gcc-14
powerpc                           g5_defconfig    gcc-11.5.0
powerpc                       katmai_defconfig    gcc-14
powerpc                    lite5200b_defconfig    gcc-16.2.0
powerpc                  mpc8313_rdb_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-14
powerpc                  mpc834x_itx_defconfig    gcc-16.2.0
powerpc                   mpc866_ads_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc              randconfig-r2104-20261209    gcc-8.5.0  cocci
powerpc              randconfig-r2105-20261209    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261210    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261209    clang-17   cocci
powerpc              randconfig-r2110-20261209    clang-19   cocci
powerpc              randconfig-r2110-20261209    gcc-15.3.0 cocci
powerpc              randconfig-r2300-20261209    clang-24   sparse
powerpc              randconfig-r2303-20261209    gcc-13.5.0 sparse
powerpc              randconfig-r2303-20261209    gcc-15.3.0 sparse
powerpc              randconfig-r2304-20261209    gcc-14     sparse
powerpc              randconfig-r2305-20261209    gcc-14     sparse
powerpc              randconfig-r2309-20261209    gcc-14     sparse
powerpc                      redwood_defconfig    gcc-11.5.0
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-11.5.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc                  xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64                         alldefconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64            randconfig-r2103-20261209    clang-22   cocci
powerpc64            randconfig-r2103-20261209    gcc-16.2.0 cocci
powerpc64            randconfig-r2103-20261209    gcc-8.5.0  cocci
powerpc64            randconfig-r2105-20261210    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261209    gcc-10.5.0 cocci
powerpc64            randconfig-r2306-20261209    gcc-14     sparse
powerpc64            randconfig-r2308-20261209    gcc-10.5.0 sparse
powerpc64            randconfig-r2308-20261210    gcc-9.5.0  sparse
powerpc64            randconfig-r2311-20261209    gcc-14     sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2301-20261209    clang-24   sparse
riscv                randconfig-r2305-20261210    gcc-13.5.0 sparse
riscv                randconfig-r2308-20261209    gcc-14     sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2200-20261209    clang-24   smatch
s390                  randconfig-2200-20261210    clang-18   smatch
s390                 randconfig-r2103-20261210    gcc-9.5.0  cocci
s390                 randconfig-r2105-20261209    gcc-14     cocci
s390                 randconfig-r2108-20261209    gcc-9.5.0  cocci
s390                 randconfig-r2110-20261209    gcc-14.4.0 cocci
s390                 randconfig-r2111-20261209    gcc-8.5.0  cocci
s390                 randconfig-r2300-20261209    gcc-13.5.0 sparse
s390                 randconfig-r2301-20261209    gcc-14     sparse
s390                 randconfig-r2302-20261209    gcc-15.3.0 sparse
s390                 randconfig-r2303-20261209    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                          ap325rxa_defconfig    gcc-16.2.0
sh                         apsh4ad0a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                          ecovec24_defconfig    gcc-11.5.0
sh                                j2_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                   randconfig-r2307-20261210    gcc-9.5.0  sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                           rsk7269_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                           sdk7780_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-14
sh                            se7206_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-11.5.0
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                         sh7757lcr_defconfig    gcc-16.2.0
sh                         sh7785lcr_defconfig    gcc-16.2.0
sh                               ul2_defconfig    gcc-11.5.0
sh                           urquell_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                randconfig-r2101-20261210    gcc-9.5.0  cocci
sparc                randconfig-r2102-20261209    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261209    clang-22   cocci
sparc                randconfig-r2108-20261209    gcc-10.5.0 cocci
sparc                randconfig-r2108-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2301-20261209    gcc-15.3.0 sparse
sparc                randconfig-r2303-20261209    gcc-14     sparse
sparc                randconfig-r2305-20261209    gcc-8.5.0  sparse
sparc                randconfig-r2306-20261209    gcc-14     sparse
sparc                        sparc32_defconfig    gcc-14
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-24   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2102-20261209    clang-22   cocci
sparc64              randconfig-r2104-20261209    clang-24   cocci
sparc64              randconfig-r2105-20261209    gcc-8.5.0  cocci
sparc64              randconfig-r2106-20261209    gcc-15.3.0 cocci
sparc64              randconfig-r2302-20261209    gcc-14     sparse
sparc64              randconfig-r2304-20261210    gcc-13.5.0 sparse
sparc64              randconfig-r2306-20261209    gcc-10.5.0 sparse
sparc64              randconfig-r2307-20261209    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2200-20261209    gcc-14     smatch
um                    randconfig-2200-20261210    clang-24   smatch
um                   randconfig-r2101-20261209    gcc-16.2.0 cocci
um                   randconfig-r2102-20261209    gcc-16.2.0 cocci
um                   randconfig-r2104-20261210    gcc-8.5.0  cocci
um                   randconfig-r2108-20261210    gcc-8.5.0  cocci
um                   randconfig-r2307-20261209    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            alldefconfig    gcc-14
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2100-20261210    clang-23   cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261210    clang-23   cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261210    clang-23   cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261210    clang-23   cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261210    clang-23   cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261210    clang-23   cocci
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-23   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-23   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-23   sparse
x86_64               randconfig-r2100-20261209    clang-22   cocci
x86_64               randconfig-r2102-20261209    clang-24   cocci
x86_64               randconfig-r2107-20261209    gcc-15.3.0 cocci
x86_64               randconfig-r2109-20261209    gcc-9.5.0  cocci
x86_64               randconfig-r2111-20261209    clang-17   cocci
x86_64               randconfig-r2304-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2307-20261209    gcc-14     sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
x86_64               randconfig-r2311-20261209    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   audio_kc705_defconfig    gcc-16.2.0
xtensa                   nommu_kc705_defconfig    gcc-11.5.0
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa               randconfig-r2100-20261209    clang-24   cocci
xtensa               randconfig-r2102-20261209    gcc-8.5.0  cocci
xtensa               randconfig-r2105-20261209    clang-24   cocci
xtensa               randconfig-r2105-20261210    gcc-9.5.0  cocci
xtensa               randconfig-r2108-20261209    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261209    gcc-15.3.0 cocci
xtensa               randconfig-r2110-20261210    gcc-8.5.0  cocci
xtensa               randconfig-r2111-20261209    gcc-10.5.0 cocci
xtensa               randconfig-r2300-20261209    gcc-15.3.0 sparse
xtensa               randconfig-r2304-20261209    gcc-15.3.0 sparse
xtensa               randconfig-r2309-20261210    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

