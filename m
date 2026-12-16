Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06578606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 01:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvczNLsa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpwlz35MHz3cHb;
	Wed, 16 Dec 2026 12:08:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797383327;
	cv=none; b=SZLArEm//KQXaCZnW5d47PIQTts2hoX0/zr8nQcsqoE4eXgTpXWIex6M5vXpKLdzbkVMF3+kHgS6gsR9RwBFwTeDSy/3HDNwZbbh/3aYOmJ2aFvcsbVM29FOn5ENZeOX0G06op7nZXyzExnKd2LQUI7GRDlSzEt0uZ2JqN/UBiRBngko56BY4cOSx5iA07UANmenh+X5fKLIH7bUBkuvYc8cU8AkWKWB0pnLk8MjDnGWYTkFZUgDCHIV4b+vB0lC9n08PQgt0xWXpHynMiocCaE1fua/AF0u4hodYNyJ07rSPlMZJ+8t/ZkiCUyffAPBuO511pzR6PcxcmbQdBFlew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797383327; c=relaxed/relaxed;
	bh=/WP6EOdCoq0fT0de42XIZ1fLuHXrQ0ugXVdb/vEByl0=;
	h=Date:From:To:Cc:Subject:Message-ID; b=m2IAOFK2gFXbxHQnGr2sJDj7dlUBXUnG1rso/XkPg8XU6Vnri9Wiv+fvUxzNe3C7m/IMFizM8ewuTgu3hRmhwhENKTiE/np+gwnUt+Zc/tqrxBNxFktz5YMMalzPi79T7Z4qQ0If1quwX/NS13aFR5S5hoeqH+ZsG+ObhXVeNgTSUGKXs/4kbQQ1gXECARWUcSnRT2vrd50opFFDlj74tHnSTrkvUPmEeEn085LQwXk3OF3LcGMUaEqO0AoFsGATmChjP3Il+roTHEkE4Wo1wHGzXJD9fGwYcQKXVCtomUCS5hD0boFEpQQwD+l/9Qr/s0jqqXsRICAYrb1xLXR3tg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvczNLsa; dkim-atps=neutral; spf=pass (client-ip=192.198.163.6; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BvczNLsa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.6; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpwlx167sz3c1D
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 12:08:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797383325; x=1828919325;
  h=date:from:to:cc:subject:message-id;
  bh=T9xqRKmKfGIxIlX+EzpPtNUVqOxu6Ar6A3ATy0bMYvc=;
  b=BvczNLsaPglk8oCo/khpsGcKyQ2t2QKVn4ZcnuHEZIstGTQVjZt/ukIc
   z0DgVqOagajJECXn3z3YZDCXxl2rreoUk5QIx0ncghtWMcwW7fyWTp9sg
   26YXQINgKG0aViZx32Csfvl+Oto1hB4G5PghTH7KjUbqBQtWB3huQjn90
   XHMYDbIxsRp9/H9pmxDrdM887Gys8zdKQR6GuujyOHdBXc7+2zaZrrG/r
   iF9W81MMJPutqRauLpq0xiuwr6d1BTyl8hHKTkA3exYOSFW1eHdxDfRIP
   XWSra1OLDMHbpmzKPpXKZcgKagpIcFwQZ5gA7VMvuRPl3ecmD72QEA2eX
   g==;
X-CSE-ConnectionGUID: jry+ySjATOCm7EG6I+B3IA==
X-CSE-MsgGUID: juo4iBJIRwSdAD9gcxHcCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="146620"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="146620"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:08:42 -0800
X-CSE-ConnectionGUID: YC20QukuTTGELbza+pM+ww==
X-CSE-MsgGUID: AQex0bo+Sm2yyURu8+JKNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17289522"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 15 Dec 2026 17:08:41 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xddVW-00000000K9f-3HVY;
	Wed, 16 Dec 2026 01:08:38 +0000
Date: Wed, 16 Dec 2026 09:08:22 +0800
From: kernel test robot <lkp@intel.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: [powerpc:next-test] BUILD SUCCESS WITH UNVERIFIED WARNING
 4aafa512fabaa72fcdd4ad30a3b301778ace1591
Message-ID: <20261216090822.7R4ozMpp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next-test
branch HEAD: 4aafa512fabaa72fcdd4ad30a3b301778ace1591  powerpc/pseries/iommu: Add check for iommu_pseries_alloc_group()

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261215041702.VebmpezL-lkp@intel.com

    arch/powerpc/boot/dts/turris1x.dtb: ethernet@25000 (gianfar): fsl,pmc-handle: b'\x00\x00\x00\x0c' is not of type 'object', 'integer', 'array', 'boolean', 'null'
    arch/powerpc/boot/dts/turris1x.dtb: ethernet@26000 (gianfar): fsl,pmc-handle: b'\x00\x00\x00\x0e' is not of type 'object', 'integer', 'array', 'boolean', 'null'

Warning ids grouped by kconfigs:

recent_errors
`-- powerpc-allnoconfig
    |-- arch-powerpc-boot-dts-turris1x.dtb:ethernet-(gianfar):fsl-pmc-handle:b-x00-x00-x00-x0c-is-not-of-type-object-integer-array-boolean-null
    `-- arch-powerpc-boot-dts-turris1x.dtb:ethernet-(gianfar):fsl-pmc-handle:b-x00-x00-x00-x0e-is-not-of-type-object-integer-array-boolean-null

elapsed time: 1617m

configs tested: 894
configs skipped: 11

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261214    gcc-13.5.0
alpha        randconfig-2000-20261215    gcc-13.5.0
alpha        randconfig-2001-20261214    gcc-13.5.0
alpha        randconfig-2001-20261215    gcc-13.5.0
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha        randconfig-2200-20261215    gcc-13.5.0 smatch
alpha       randconfig-r2101-20261215    gcc-8.5.0  cocci
alpha       randconfig-r2103-20261215    gcc-8.5.0  cocci
alpha       randconfig-r2103-20261215    gcc-9.5.0  cocci
alpha       randconfig-r2104-20261215    gcc-14.4.0 cocci
alpha       randconfig-r2105-20261215    gcc-9.5.0  cocci
alpha       randconfig-r2106-20261215    gcc-13.5.0 cocci
alpha       randconfig-r2106-20261215    gcc-9.5.0  cocci
alpha       randconfig-r2107-20261214    gcc-14.4.0 cocci
alpha       randconfig-r2108-20261215    gcc-8.5.0  cocci
alpha       randconfig-r2109-20261215    gcc-14     cocci
alpha       randconfig-r2110-20261214    gcc-11.5.0 cocci
alpha       randconfig-r2110-20261215    gcc-16.2.0 cocci
alpha       randconfig-r2300-20261215    clang-23   sparse
alpha       randconfig-r2301-20261215    clang-21   sparse
alpha       randconfig-r2301-20261215    gcc-15.3.0 sparse
alpha       randconfig-r2305-20261215    clang-23   sparse
alpha       randconfig-r2306-20261214    gcc-11.5.0 sparse
alpha       randconfig-r2307-20261214    gcc-8.5.0  sparse
alpha       randconfig-r2307-20261215    gcc-11.5.0 sparse
alpha       randconfig-r2307-20261215    gcc-16.2.0 sparse
alpha       randconfig-r2309-20261215    gcc-15.3.0 sparse
alpha       randconfig-r2310-20261215    gcc-10.5.0 sparse
arc                      alldefconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc                    hsdk_defconfig    gcc-16.2.0
arc                nsim_700_defconfig    gcc-16.2.0
arc             nsimosci_hs_defconfig    gcc-16.2.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2000-20261215    gcc-13.5.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2001-20261215    gcc-13.5.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2002-20261215    gcc-13.5.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2003-20261215    gcc-13.5.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2004-20261215    gcc-13.5.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2005-20261215    gcc-13.5.0
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2006-20261215    clang-17
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2007-20261215    clang-17
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc          randconfig-2200-20261215    gcc-9.5.0  smatch
arc         randconfig-r2101-20261214    clang-24   cocci
arc         randconfig-r2102-20261215    gcc-8.5.0  cocci
arc         randconfig-r2104-20261214    clang-24   cocci
arc         randconfig-r2104-20261214    gcc-11.5.0 cocci
arc         randconfig-r2104-20261215    gcc-8.5.0  cocci
arc         randconfig-r2105-20261214    gcc-10.5.0 cocci
arc         randconfig-r2105-20261215    gcc-8.5.0  cocci
arc         randconfig-r2107-20261215    gcc-14.4.0 cocci
arc         randconfig-r2108-20261215    gcc-14     cocci
arc         randconfig-r2108-20261215    gcc-9.5.0  cocci
arc         randconfig-r2109-20261215    gcc-14.4.0 cocci
arc         randconfig-r2300-20261214    gcc-13.5.0 sparse
arc         randconfig-r2301-20261214    gcc-11.5.0 sparse
arc         randconfig-r2301-20261215    clang-24   sparse
arc         randconfig-r2302-20261215    gcc-8.5.0  sparse
arc         randconfig-r2306-20261214    gcc-11.5.0 sparse
arc         randconfig-r2306-20261215    gcc-10.5.0 sparse
arc         randconfig-r2308-20261215    gcc-10.5.0 sparse
arc         randconfig-r2309-20261214    gcc-11.5.0 sparse
arc         randconfig-r2310-20261214    gcc-8.5.0  sparse
arc         randconfig-r2310-20261215    gcc-10.5.0 sparse
arc         randconfig-r2311-20261214    gcc-11.5.0 sparse
arc                   tb10x_defconfig    gcc-16.2.0
arc                vdk_hs38_defconfig    clang-22
arm               aspeed_g4_defconfig    gcc-16.2.0
arm                 axm55xx_defconfig    clang-24
arm                 bcm2835_defconfig    gcc-16.2.0
arm                clps711x_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    gcc-16.2.0
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm              integrator_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    gcc-16.2.0
arm               netwinder_defconfig    clang-22
arm                  pxa168_defconfig    clang-24
arm                  pxa168_defconfig    gcc-16.2.0
arm                  pxa3xx_defconfig    gcc-16.2.0
arm                     pxa_defconfig    clang-24
arm          randconfig-2000-20261214    gcc-11.5.0
arm          randconfig-2000-20261215    clang-24
arm          randconfig-2001-20261214    gcc-11.5.0
arm          randconfig-2001-20261215    clang-24
arm          randconfig-2002-20261214    gcc-11.5.0
arm          randconfig-2002-20261215    clang-24
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2003-20261215    clang-17
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2004-20261215    clang-17
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2005-20261215    clang-17
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2006-20261215    clang-17
arm          randconfig-2200-20261214    gcc-8.5.0  smatch
arm          randconfig-2200-20261215    clang-17   smatch
arm         randconfig-r2102-20261214    clang-24   cocci
arm         randconfig-r2103-20261215    clang-24   cocci
arm         randconfig-r2104-20261214    gcc-9.5.0  cocci
arm         randconfig-r2105-20261215    gcc-11.5.0 cocci
arm         randconfig-r2106-20261215    gcc-14     cocci
arm         randconfig-r2106-20261215    gcc-14.4.0 cocci
arm         randconfig-r2109-20261214    gcc-11.5.0 cocci
arm         randconfig-r2110-20261215    gcc-9.5.0  cocci
arm         randconfig-r2111-20261214    clang-22   cocci
arm         randconfig-r2111-20261215    gcc-8.5.0  cocci
arm         randconfig-r2300-20261215    clang-21   sparse
arm         randconfig-r2301-20261214    clang-20   sparse
arm         randconfig-r2301-20261215    gcc-8.5.0  sparse
arm         randconfig-r2302-20261214    clang-24   sparse
arm         randconfig-r2305-20261214    gcc-10.5.0 sparse
arm         randconfig-r2309-20261215    gcc-10.5.0 sparse
arm         randconfig-r2310-20261215    gcc-9.5.0  sparse
arm         randconfig-r2311-20261215    gcc-16.2.0 sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                   u8500_defconfig    gcc-16.2.0
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                    alldefconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261214    gcc-11.5.0
arm64        randconfig-2000-20261215    clang-24
arm64        randconfig-2001-20261214    gcc-11.5.0
arm64        randconfig-2001-20261215    clang-24
arm64        randconfig-2002-20261214    gcc-11.5.0
arm64        randconfig-2002-20261215    clang-24
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2003-20261215    gcc-16.2.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2004-20261215    gcc-16.2.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2005-20261215    gcc-16.2.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2006-20261215    gcc-16.2.0
arm64        randconfig-2200-20261214    gcc-8.5.0  smatch
arm64        randconfig-2200-20261215    clang-21   smatch
arm64       randconfig-r2100-20261215    clang-24   cocci
arm64       randconfig-r2104-20261215    gcc-16.2.0 cocci
arm64       randconfig-r2105-20261215    gcc-10.5.0 cocci
arm64       randconfig-r2105-20261215    gcc-8.5.0  cocci
arm64       randconfig-r2107-20261215    gcc-10.5.0 cocci
arm64       randconfig-r2108-20261215    gcc-16.2.0 cocci
arm64       randconfig-r2110-20261214    clang-22   cocci
arm64       randconfig-r2303-20261214    gcc-11.5.0 sparse
arm64       randconfig-r2303-20261215    gcc-8.5.0  sparse
arm64       randconfig-r2304-20261215    clang-23   sparse
arm64       randconfig-r2304-20261215    gcc-8.5.0  sparse
arm64       randconfig-r2306-20261214    gcc-8.5.0  sparse
arm64       randconfig-r2306-20261215    gcc-9.5.0  sparse
arm64       randconfig-r2309-20261214    clang-24   sparse
arm64       randconfig-r2309-20261214    gcc-8.5.0  sparse
arm64       randconfig-r2310-20261214    clang-24   sparse
csky                        defconfig    clang-22
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2000-20261215    gcc-15.3.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2001-20261215    gcc-15.3.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2002-20261215    gcc-16.2.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2003-20261215    gcc-16.2.0
csky         randconfig-2200-20261214    gcc-12.5.0 smatch
csky         randconfig-2200-20261215    gcc-9.5.0  smatch
csky        randconfig-r2100-20261214    gcc-10.5.0 cocci
csky        randconfig-r2100-20261214    gcc-8.5.0  cocci
csky        randconfig-r2100-20261215    gcc-9.5.0  cocci
csky        randconfig-r2101-20261215    clang-19   cocci
csky        randconfig-r2101-20261215    gcc-16.2.0 cocci
csky        randconfig-r2102-20261214    gcc-11.5.0 cocci
csky        randconfig-r2102-20261215    clang-24   cocci
csky        randconfig-r2103-20261215    gcc-16.2.0 cocci
csky        randconfig-r2104-20261214    gcc-8.5.0  cocci
csky        randconfig-r2105-20261214    clang-24   cocci
csky        randconfig-r2107-20261214    gcc-11.5.0 cocci
csky        randconfig-r2109-20261215    gcc-10.5.0 cocci
csky        randconfig-r2110-20261215    gcc-14.4.0 cocci
csky        randconfig-r2111-20261215    gcc-15.3.0 cocci
csky        randconfig-r2302-20261214    gcc-13.5.0 sparse
csky        randconfig-r2302-20261215    gcc-8.5.0  sparse
csky        randconfig-r2303-20261215    clang-23   sparse
csky        randconfig-r2304-20261215    gcc-15.3.0 sparse
csky        randconfig-r2306-20261215    gcc-14.4.0 sparse
csky        randconfig-r2307-20261215    gcc-9.5.0  sparse
csky        randconfig-r2311-20261215    gcc-10.5.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2000-20261215    gcc-15.3.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261215    gcc-15.3.0
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2002-20261215    clang-17
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2003-20261215    clang-17
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon      randconfig-2200-20261215    clang-24   smatch
hexagon     randconfig-r2101-20261215    clang-24   cocci
hexagon     randconfig-r2102-20261214    gcc-10.5.0 cocci
hexagon     randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2107-20261215    gcc-9.5.0  cocci
hexagon     randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2109-20261215    gcc-16.2.0 cocci
hexagon     randconfig-r2111-20261215    gcc-14     cocci
hexagon     randconfig-r2300-20261215    clang-24   sparse
hexagon     randconfig-r2303-20261215    clang-23   sparse
hexagon     randconfig-r2303-20261215    clang-24   sparse
hexagon     randconfig-r2306-20261215    gcc-15.3.0 sparse
hexagon     randconfig-r2309-20261214    gcc-8.5.0  sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261214    gcc-14
i386         randconfig-2000-20261215    clang-23
i386         randconfig-2001-20261214    gcc-14
i386         randconfig-2001-20261215    clang-23
i386         randconfig-2002-20261214    gcc-14
i386         randconfig-2002-20261215    clang-23
i386         randconfig-2003-20261214    gcc-14
i386         randconfig-2003-20261215    clang-23
i386         randconfig-2004-20261214    gcc-14
i386         randconfig-2004-20261215    clang-23
i386         randconfig-2005-20261214    gcc-14
i386         randconfig-2005-20261215    clang-23
i386         randconfig-2006-20261214    gcc-14
i386         randconfig-2006-20261215    clang-23
i386         randconfig-2007-20261214    gcc-14
i386         randconfig-2007-20261215    clang-23
i386         randconfig-2008-20261214    gcc-14
i386         randconfig-2008-20261215    clang-23
i386         randconfig-2009-20261214    gcc-14
i386         randconfig-2009-20261215    clang-23
i386         randconfig-2010-20261214    gcc-14
i386         randconfig-2010-20261215    clang-23
i386         randconfig-2011-20261214    gcc-14
i386         randconfig-2011-20261215    clang-23
i386         randconfig-2012-20261214    gcc-14
i386         randconfig-2012-20261215    clang-23
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2100-20261215    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2101-20261215    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2102-20261215    clang-23   cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2103-20261215    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2104-20261215    clang-23   cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2105-20261215    clang-23   cocci
i386         randconfig-2200-20261214    clang-23   smatch
i386         randconfig-2200-20261215    gcc-14     smatch
i386         randconfig-2300-20261214    clang-23   sparse
i386         randconfig-2300-20261215    clang-23   sparse
i386         randconfig-2301-20261214    clang-23   sparse
i386         randconfig-2301-20261215    clang-23   sparse
i386         randconfig-2302-20261214    clang-23   sparse
i386         randconfig-2302-20261215    clang-23   sparse
i386        randconfig-r2103-20261214    gcc-10.5.0 cocci
i386        randconfig-r2104-20261215    clang-24   cocci
i386        randconfig-r2105-20261214    gcc-12.5.0 cocci
i386        randconfig-r2106-20261215    gcc-9.5.0  cocci
i386        randconfig-r2107-20261215    gcc-14     cocci
i386        randconfig-r2109-20261214    gcc-14.4.0 cocci
i386        randconfig-r2109-20261215    gcc-14     cocci
i386        randconfig-r2109-20261215    gcc-9.5.0  cocci
i386        randconfig-r2110-20261215    gcc-14     cocci
i386        randconfig-r2111-20261215    gcc-14.4.0 cocci
i386        randconfig-r2301-20261214    gcc-8.5.0  sparse
i386        randconfig-r2305-20261215    gcc-15.3.0 sparse
i386        randconfig-r2307-20261215    gcc-8.5.0  sparse
i386        randconfig-r2308-20261214    gcc-11.5.0 sparse
i386        randconfig-r2310-20261214    gcc-11.5.0 sparse
i386        randconfig-r2311-20261214    gcc-11.5.0 sparse
i386        randconfig-r2311-20261214    gcc-8.5.0  sparse
i386        randconfig-r2311-20261215    gcc-10.5.0 sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2000-20261215    gcc-9.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261215    gcc-9.5.0
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2002-20261215    clang-17
loongarch    randconfig-2003-20261214    clang-18
loongarch    randconfig-2003-20261215    clang-17
loongarch    randconfig-2200-20261215    clang-18   smatch
loongarch   randconfig-r2100-20261215    gcc-14.4.0 cocci
loongarch   randconfig-r2100-20261215    gcc-8.5.0  cocci
loongarch   randconfig-r2103-20261215    gcc-11.5.0 cocci
loongarch   randconfig-r2104-20261215    gcc-9.5.0  cocci
loongarch   randconfig-r2105-20261215    clang-24   cocci
loongarch   randconfig-r2107-20261214    gcc-14.4.0 cocci
loongarch   randconfig-r2108-20261214    clang-23   cocci
loongarch   randconfig-r2300-20261215    gcc-8.5.0  sparse
loongarch   randconfig-r2302-20261214    gcc-10.5.0 sparse
loongarch   randconfig-r2307-20261214    gcc-11.5.0 sparse
loongarch   randconfig-r2308-20261215    gcc-16.2.0 sparse
m68k               bvme6000_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k               m5208evb_defconfig    clang-24
m68k               m5235evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                  multi_defconfig    clang-22
m68k                  multi_defconfig    clang-24
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261214    gcc-13.5.0
m68k         randconfig-2000-20261215    gcc-13.5.0
m68k         randconfig-2001-20261214    gcc-13.5.0
m68k         randconfig-2001-20261215    gcc-13.5.0
m68k         randconfig-2200-20261214    gcc-13.5.0 smatch
m68k         randconfig-2200-20261215    gcc-12.5.0 smatch
m68k        randconfig-r2100-20261214    gcc-12.5.0 cocci
m68k        randconfig-r2101-20261215    gcc-9.5.0  cocci
m68k        randconfig-r2102-20261215    clang-17   cocci
m68k        randconfig-r2102-20261215    clang-19   cocci
m68k        randconfig-r2103-20261215    clang-19   cocci
m68k        randconfig-r2103-20261215    gcc-10.5.0 cocci
m68k        randconfig-r2105-20261215    gcc-8.5.0  cocci
m68k        randconfig-r2107-20261214    clang-22   cocci
m68k        randconfig-r2108-20261215    gcc-14     cocci
m68k        randconfig-r2110-20261215    gcc-16.2.0 cocci
m68k        randconfig-r2111-20261215    gcc-13.5.0 cocci
m68k        randconfig-r2111-20261215    gcc-16.2.0 cocci
m68k        randconfig-r2302-20261214    gcc-11.5.0 sparse
m68k        randconfig-r2303-20261214    clang-24   sparse
m68k        randconfig-r2304-20261214    gcc-13.5.0 sparse
m68k        randconfig-r2305-20261215    gcc-14.4.0 sparse
m68k        randconfig-r2305-20261215    gcc-8.5.0  sparse
m68k        randconfig-r2308-20261214    gcc-11.5.0 sparse
m68k        randconfig-r2310-20261214    gcc-15.3.0 sparse
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261214    gcc-13.5.0
microblaze   randconfig-2000-20261215    gcc-13.5.0
microblaze   randconfig-2001-20261215    gcc-13.5.0
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze   randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze  randconfig-r2100-20261215    gcc-16.2.0 cocci
microblaze  randconfig-r2102-20261215    gcc-8.5.0  cocci
microblaze  randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze  randconfig-r2108-20261215    gcc-15.3.0 cocci
microblaze  randconfig-r2110-20261214    clang-22   cocci
microblaze  randconfig-r2111-20261214    gcc-14.4.0 cocci
microblaze  randconfig-r2300-20261214    gcc-10.5.0 sparse
microblaze  randconfig-r2303-20261214    gcc-13.5.0 sparse
microblaze  randconfig-r2303-20261215    gcc-15.3.0 sparse
microblaze  randconfig-r2305-20261214    gcc-11.5.0 sparse
microblaze  randconfig-r2306-20261214    clang-24   sparse
microblaze  randconfig-r2307-20261214    gcc-8.5.0  sparse
microblaze  randconfig-r2307-20261215    gcc-16.2.0 sparse
microblaze  randconfig-r2308-20261215    gcc-11.5.0 sparse
microblaze  randconfig-r2309-20261215    gcc-9.5.0  sparse
microblaze  randconfig-r2310-20261215    gcc-11.5.0 sparse
mips                  ath25_defconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips             decstation_defconfig    gcc-16.2.0
mips                  eyeq5_defconfig    gcc-16.2.0
mips                   gcw0_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-24
mips              maltaaprp_defconfig    clang-24
mips              maltasmvp_defconfig    gcc-16.2.0
mips            maltaup_xpa_defconfig    clang-24
mips                   mtx1_defconfig    clang-24
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2000-20261215    gcc-8.5.0
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2001-20261215    gcc-8.5.0
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2002-20261215    gcc-8.5.0
mips         randconfig-2200-20261215    clang-17   smatch
mips        randconfig-r2100-20261214    gcc-8.5.0  cocci
mips        randconfig-r2101-20261214    clang-24   cocci
mips        randconfig-r2101-20261215    gcc-14.4.0 cocci
mips        randconfig-r2102-20261214    clang-24   cocci
mips        randconfig-r2103-20261214    gcc-8.5.0  cocci
mips        randconfig-r2103-20261215    clang-17   cocci
mips        randconfig-r2104-20261214    gcc-10.5.0 cocci
mips        randconfig-r2104-20261215    gcc-10.5.0 cocci
mips        randconfig-r2105-20261214    clang-24   cocci
mips        randconfig-r2106-20261214    gcc-14.4.0 cocci
mips        randconfig-r2106-20261215    gcc-14     cocci
mips        randconfig-r2107-20261215    gcc-14     cocci
mips        randconfig-r2108-20261215    gcc-16.2.0 cocci
mips        randconfig-r2109-20261215    gcc-9.5.0  cocci
mips        randconfig-r2111-20261215    gcc-9.5.0  cocci
mips        randconfig-r2300-20261215    gcc-15.3.0 sparse
mips        randconfig-r2301-20261214    gcc-13.5.0 sparse
mips        randconfig-r2302-20261215    gcc-8.5.0  sparse
mips        randconfig-r2305-20261214    gcc-13.5.0 sparse
mips        randconfig-r2306-20261215    gcc-12.5.0 sparse
mips        randconfig-r2308-20261214    clang-24   sparse
mips        randconfig-r2308-20261214    gcc-8.5.0  sparse
mips        randconfig-r2309-20261214    gcc-8.5.0  sparse
mips        randconfig-r2311-20261214    gcc-8.5.0  sparse
mips               rbtx49xx_defconfig    clang-24
mips               rbtx49xx_defconfig    gcc-16.2.0
mips                vocore2_defconfig    clang-24
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2000-20261215    gcc-9.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2001-20261215    gcc-9.5.0
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2002-20261215    clang-17
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2003-20261215    clang-17
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
nios2        randconfig-2200-20261215    gcc-9.5.0  smatch
nios2       randconfig-r2100-20261215    gcc-10.5.0 cocci
nios2       randconfig-r2100-20261215    gcc-8.5.0  cocci
nios2       randconfig-r2103-20261215    gcc-8.5.0  cocci
nios2       randconfig-r2104-20261214    gcc-12.5.0 cocci
nios2       randconfig-r2104-20261215    clang-17   cocci
nios2       randconfig-r2106-20261215    gcc-16.2.0 cocci
nios2       randconfig-r2111-20261214    gcc-14.4.0 cocci
nios2       randconfig-r2301-20261214    gcc-10.5.0 sparse
nios2       randconfig-r2303-20261215    gcc-8.5.0  sparse
nios2       randconfig-r2304-20261215    clang-24   sparse
nios2       randconfig-r2308-20261215    gcc-8.5.0  sparse
nios2       randconfig-r2309-20261214    gcc-15.3.0 sparse
nios2       randconfig-r2310-20261214    gcc-8.5.0  sparse
nios2       randconfig-r2311-20261215    gcc-9.5.0  sparse
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2000-20261215    gcc-8.5.0
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2001-20261215    gcc-8.5.0
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2002-20261215    gcc-8.5.0
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc    randconfig-r2100-20261214    clang-24   cocci
openrisc    randconfig-r2101-20261215    clang-17   cocci
openrisc    randconfig-r2101-20261215    clang-24   cocci
openrisc    randconfig-r2104-20261215    gcc-11.5.0 cocci
openrisc    randconfig-r2105-20261214    gcc-8.5.0  cocci
openrisc    randconfig-r2105-20261215    gcc-9.5.0  cocci
openrisc    randconfig-r2106-20261215    gcc-10.5.0 cocci
openrisc    randconfig-r2109-20261215    gcc-8.5.0  cocci
openrisc    randconfig-r2110-20261215    gcc-10.5.0 cocci
openrisc    randconfig-r2300-20261215    gcc-14.4.0 sparse
openrisc    randconfig-r2301-20261215    gcc-8.5.0  sparse
openrisc    randconfig-r2304-20261214    gcc-11.5.0 sparse
openrisc    randconfig-r2306-20261214    gcc-8.5.0  sparse
openrisc    randconfig-r2307-20261215    gcc-10.5.0 sparse
openrisc    randconfig-r2308-20261214    gcc-15.3.0 sparse
openrisc    randconfig-r2309-20261215    gcc-16.2.0 sparse
openrisc               virt_defconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-64bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2000-20261215    gcc-9.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2001-20261215    gcc-9.5.0
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2002-20261215    gcc-10.5.0
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2003-20261215    gcc-10.5.0
parisc       randconfig-2200-20261214    gcc-10.5.0 smatch
parisc       randconfig-2200-20261215    gcc-11.5.0 smatch
parisc      randconfig-r2100-20261215    gcc-8.5.0  cocci
parisc      randconfig-r2105-20261214    gcc-11.5.0 cocci
parisc      randconfig-r2105-20261215    clang-24   cocci
parisc      randconfig-r2107-20261214    clang-23   cocci
parisc      randconfig-r2107-20261215    gcc-15.3.0 cocci
parisc      randconfig-r2107-20261215    gcc-16.2.0 cocci
parisc      randconfig-r2109-20261215    gcc-13.5.0 cocci
parisc      randconfig-r2110-20261215    gcc-13.5.0 cocci
parisc      randconfig-r2111-20261215    gcc-16.2.0 cocci
parisc      randconfig-r2111-20261215    gcc-9.5.0  cocci
parisc      randconfig-r2300-20261214    clang-24   sparse
parisc      randconfig-r2300-20261214    gcc-8.5.0  sparse
parisc      randconfig-r2301-20261214    clang-24   sparse
parisc      randconfig-r2301-20261215    clang-23   sparse
parisc      randconfig-r2304-20261215    clang-21   sparse
parisc      randconfig-r2306-20261215    gcc-8.5.0  sparse
parisc      randconfig-r2309-20261215    gcc-14.4.0 sparse
parisc      randconfig-r2311-20261215    gcc-12.5.0 sparse
parisc64                    defconfig    clang-22
powerpc            amigaone_defconfig    clang-24
powerpc           bluestone_defconfig    clang-24
powerpc               ebony_defconfig    clang-22
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc           lite5200b_defconfig    gcc-16.2.0
powerpc           microwatt_defconfig    gcc-16.2.0
powerpc         mpc832x_rdb_defconfig    clang-24
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc             powernv_defconfig    gcc-16.2.0
powerpc             ppa8548_defconfig    clang-24
powerpc              ppc44x_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2000-20261215    clang-23
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261215    clang-23
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261215    clang-23
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261215    gcc-10.5.0
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261215    gcc-10.5.0
powerpc      randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc      randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc     randconfig-r2100-20261214    clang-24   cocci
powerpc     randconfig-r2100-20261214    gcc-11.5.0 cocci
powerpc     randconfig-r2101-20261215    gcc-11.5.0 cocci
powerpc     randconfig-r2102-20261215    gcc-14.4.0 cocci
powerpc     randconfig-r2303-20261215    gcc-8.5.0  sparse
powerpc     randconfig-r2304-20261215    gcc-8.5.0  sparse
powerpc     randconfig-r2305-20261214    gcc-8.5.0  sparse
powerpc     randconfig-r2305-20261215    clang-23   sparse
powerpc     randconfig-r2306-20261215    gcc-10.5.0 sparse
powerpc     randconfig-r2307-20261214    clang-24   sparse
powerpc     randconfig-r2308-20261215    gcc-10.5.0 sparse
powerpc     randconfig-r2308-20261215    gcc-14.4.0 sparse
powerpc     randconfig-r2308-20261215    gcc-15.3.0 sparse
powerpc     randconfig-r2311-20261215    gcc-11.5.0 sparse
powerpc            sam440ep_defconfig    clang-24
powerpc            socrates_defconfig    gcc-16.2.0
powerpc          storcenter_defconfig    gcc-16.2.0
powerpc             stx_gp3_defconfig    gcc-16.2.0
powerpc             tqm8540_defconfig    gcc-16.2.0
powerpc64                alldefconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2000-20261215    clang-23
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261215    clang-23
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261215    clang-23
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261215    gcc-10.5.0
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261215    gcc-10.5.0
powerpc64    randconfig-2200-20261214    gcc-11.5.0 smatch
powerpc64    randconfig-2200-20261215    clang-17   smatch
powerpc64   randconfig-r2101-20261214    gcc-10.5.0 cocci
powerpc64   randconfig-r2103-20261215    gcc-8.5.0  cocci
powerpc64   randconfig-r2104-20261215    gcc-8.5.0  cocci
powerpc64   randconfig-r2104-20261215    gcc-9.5.0  cocci
powerpc64   randconfig-r2107-20261214    gcc-14.4.0 cocci
powerpc64   randconfig-r2109-20261215    gcc-15.3.0 cocci
powerpc64   randconfig-r2303-20261214    gcc-10.5.0 sparse
powerpc64   randconfig-r2303-20261214    gcc-8.5.0  sparse
powerpc64   randconfig-r2303-20261215    clang-21   sparse
powerpc64   randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64   randconfig-r2307-20261215    gcc-14.4.0 sparse
powerpc64   randconfig-r2309-20261215    gcc-9.5.0  sparse
powerpc64   randconfig-r2310-20261215    gcc-9.5.0  sparse
riscv                    alldefconfig    clang-22
riscv                    alldefconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2000-20261215    clang-24
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2001-20261215    clang-24
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2002-20261215    clang-24
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2003-20261215    clang-24
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2004-20261215    clang-24
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2005-20261215    clang-24
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2006-20261215    gcc-8.5.0
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2007-20261215    gcc-8.5.0
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv        randconfig-2200-20261215    gcc-12.5.0 smatch
riscv       randconfig-r2100-20261215    clang-19   cocci
riscv       randconfig-r2100-20261215    gcc-9.5.0  cocci
riscv       randconfig-r2102-20261215    gcc-8.5.0  cocci
riscv       randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2103-20261215    gcc-14.4.0 cocci
riscv       randconfig-r2103-20261215    gcc-9.5.0  cocci
riscv       randconfig-r2104-20261214    clang-24   cocci
riscv       randconfig-r2104-20261215    clang-19   cocci
riscv       randconfig-r2105-20261215    clang-17   cocci
riscv       randconfig-r2106-20261215    gcc-15.3.0 cocci
riscv       randconfig-r2106-20261215    gcc-8.5.0  cocci
riscv       randconfig-r2108-20261214    clang-22   cocci
riscv       randconfig-r2108-20261215    gcc-13.5.0 cocci
riscv       randconfig-r2108-20261215    gcc-14.4.0 cocci
riscv       randconfig-r2109-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2110-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2307-20261214    gcc-8.5.0  sparse
riscv       randconfig-r2308-20261214    gcc-8.5.0  sparse
riscv       randconfig-r2311-20261215    gcc-8.5.0  sparse
s390                  debug_defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2000-20261215    gcc-10.5.0
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2001-20261215    gcc-10.5.0
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2002-20261215    gcc-10.5.0
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2003-20261215    gcc-10.5.0
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2004-20261215    gcc-10.5.0
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2005-20261215    gcc-10.5.0
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2006-20261215    gcc-8.5.0
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2007-20261215    gcc-8.5.0
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390         randconfig-2200-20261215    gcc-8.5.0  smatch
s390        randconfig-r2101-20261215    gcc-10.5.0 cocci
s390        randconfig-r2102-20261214    gcc-8.5.0  cocci
s390        randconfig-r2103-20261214    gcc-11.5.0 cocci
s390        randconfig-r2103-20261215    gcc-8.5.0  cocci
s390        randconfig-r2106-20261214    clang-22   cocci
s390        randconfig-r2106-20261214    clang-23   cocci
s390        randconfig-r2107-20261215    gcc-8.5.0  cocci
s390        randconfig-r2109-20261215    gcc-16.2.0 cocci
s390        randconfig-r2111-20261214    clang-22   cocci
s390        randconfig-r2111-20261215    gcc-10.5.0 cocci
s390        randconfig-r2300-20261214    clang-20   sparse
s390        randconfig-r2302-20261215    clang-21   sparse
s390        randconfig-r2304-20261214    gcc-8.5.0  sparse
s390        randconfig-r2304-20261215    gcc-8.5.0  sparse
s390        randconfig-r2306-20261215    gcc-11.5.0 sparse
s390        randconfig-r2309-20261214    gcc-11.5.0 sparse
s390        randconfig-r2309-20261215    gcc-8.5.0  sparse
s390        randconfig-r2311-20261214    clang-24   sparse
s390        randconfig-r2311-20261215    gcc-9.5.0  sparse
s390               zfcpdump_defconfig    gcc-16.2.0
sh                 apsh4a3a_defconfig    clang-24
sh                          defconfig    gcc-14
sh                dreamcast_defconfig    gcc-16.2.0
sh                     espt_defconfig    clang-24
sh                    hp6xx_defconfig    gcc-16.2.0
sh                  kfr2r09_defconfig    clang-24
sh             magicpanelr2_defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    clang-24
sh                  r7785rp_defconfig    clang-24
sh           randconfig-2000-20261214    gcc-10.5.0
sh           randconfig-2000-20261215    gcc-15.3.0
sh           randconfig-2001-20261214    gcc-10.5.0
sh           randconfig-2001-20261215    gcc-15.3.0
sh           randconfig-2002-20261214    gcc-10.5.0
sh           randconfig-2002-20261215    gcc-15.3.0
sh           randconfig-2003-20261214    gcc-10.5.0
sh           randconfig-2003-20261215    gcc-15.3.0
sh           randconfig-2004-20261214    gcc-10.5.0
sh           randconfig-2004-20261215    gcc-15.3.0
sh           randconfig-2005-20261214    gcc-10.5.0
sh           randconfig-2005-20261215    gcc-15.3.0
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2006-20261215    gcc-8.5.0
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2007-20261215    gcc-8.5.0
sh           randconfig-2200-20261215    gcc-13.5.0 smatch
sh          randconfig-r2101-20261214    gcc-12.5.0 cocci
sh          randconfig-r2101-20261215    gcc-8.5.0  cocci
sh          randconfig-r2101-20261215    gcc-9.5.0  cocci
sh          randconfig-r2102-20261214    gcc-12.5.0 cocci
sh          randconfig-r2102-20261215    gcc-11.5.0 cocci
sh          randconfig-r2102-20261215    gcc-8.5.0  cocci
sh          randconfig-r2106-20261215    gcc-16.2.0 cocci
sh          randconfig-r2107-20261215    gcc-9.5.0  cocci
sh          randconfig-r2108-20261214    gcc-14.4.0 cocci
sh          randconfig-r2108-20261215    gcc-9.5.0  cocci
sh          randconfig-r2111-20261214    clang-23   cocci
sh          randconfig-r2301-20261215    clang-23   sparse
sh          randconfig-r2301-20261215    gcc-8.5.0  sparse
sh          randconfig-r2304-20261215    clang-23   sparse
sh          randconfig-r2305-20261214    clang-20   sparse
sh          randconfig-r2305-20261215    clang-24   sparse
sh          randconfig-r2306-20261214    gcc-15.3.0 sparse
sh          randconfig-r2307-20261215    gcc-9.5.0  sparse
sh          randconfig-r2308-20261215    gcc-9.5.0  sparse
sh          randconfig-r2310-20261215    gcc-16.2.0 sparse
sh                  rsk7203_defconfig    gcc-16.2.0
sh                  rsk7264_defconfig    clang-24
sh                   se7721_defconfig    clang-24
sh                   se7722_defconfig    gcc-16.2.0
sh           sh7724_generic_defconfig    clang-24
sh                sh7757lcr_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    clang-24
sh                    shmin_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2000-20261215    clang-21
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2001-20261215    clang-21
sparc        randconfig-2002-20261214    gcc-14
sparc        randconfig-2002-20261215    gcc-14
sparc        randconfig-2003-20261214    gcc-14
sparc        randconfig-2003-20261215    gcc-14
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc        randconfig-2200-20261215    gcc-8.5.0  smatch
sparc       randconfig-r2100-20261214    gcc-9.5.0  cocci
sparc       randconfig-r2100-20261215    clang-17   cocci
sparc       randconfig-r2101-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2103-20261214    gcc-12.5.0 cocci
sparc       randconfig-r2104-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2104-20261215    gcc-8.5.0  cocci
sparc       randconfig-r2105-20261214    gcc-8.5.0  cocci
sparc       randconfig-r2108-20261214    gcc-14.4.0 cocci
sparc       randconfig-r2109-20261214    clang-22   cocci
sparc       randconfig-r2110-20261215    gcc-8.5.0  cocci
sparc       randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc       randconfig-r2302-20261215    clang-23   sparse
sparc       randconfig-r2302-20261215    gcc-15.3.0 sparse
sparc       randconfig-r2304-20261215    gcc-14.4.0 sparse
sparc       randconfig-r2307-20261214    gcc-11.5.0 sparse
sparc       randconfig-r2307-20261215    gcc-12.5.0 sparse
sparc       randconfig-r2308-20261215    gcc-16.2.0 sparse
sparc       randconfig-r2309-20261215    gcc-11.5.0 sparse
sparc       randconfig-r2310-20261214    gcc-11.5.0 sparse
sparc       randconfig-r2310-20261215    gcc-16.2.0 sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2000-20261215    clang-21
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2001-20261215    clang-21
sparc64      randconfig-2002-20261214    gcc-14
sparc64      randconfig-2002-20261215    gcc-14
sparc64      randconfig-2003-20261214    gcc-14
sparc64      randconfig-2003-20261215    gcc-14
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64      randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64     randconfig-r2102-20261215    clang-24   cocci
sparc64     randconfig-r2102-20261215    gcc-9.5.0  cocci
sparc64     randconfig-r2103-20261214    gcc-9.5.0  cocci
sparc64     randconfig-r2103-20261215    clang-24   cocci
sparc64     randconfig-r2104-20261215    clang-24   cocci
sparc64     randconfig-r2105-20261214    gcc-9.5.0  cocci
sparc64     randconfig-r2105-20261215    gcc-16.2.0 cocci
sparc64     randconfig-r2107-20261215    gcc-16.2.0 cocci
sparc64     randconfig-r2108-20261214    clang-22   cocci
sparc64     randconfig-r2109-20261214    clang-23   cocci
sparc64     randconfig-r2110-20261215    gcc-9.5.0  cocci
sparc64     randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64     randconfig-r2111-20261215    gcc-14     cocci
sparc64     randconfig-r2300-20261214    gcc-11.5.0 sparse
sparc64     randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc64     randconfig-r2305-20261215    gcc-8.5.0  sparse
sparc64     randconfig-r2307-20261215    gcc-10.5.0 sparse
sparc64     randconfig-r2310-20261214    gcc-8.5.0  sparse
sparc64     randconfig-r2310-20261215    gcc-10.5.0 sparse
sparc64     randconfig-r2310-20261215    gcc-15.3.0 sparse
sparc64     randconfig-r2311-20261215    gcc-14.4.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261214    clang-20
um           randconfig-2000-20261215    clang-21
um           randconfig-2001-20261214    clang-20
um           randconfig-2001-20261215    clang-21
um           randconfig-2002-20261214    gcc-14
um           randconfig-2002-20261215    gcc-14
um           randconfig-2003-20261214    gcc-14
um           randconfig-2003-20261215    gcc-14
um           randconfig-2200-20261215    gcc-14     smatch
um          randconfig-r2100-20261215    clang-24   cocci
um          randconfig-r2100-20261215    gcc-8.5.0  cocci
um          randconfig-r2101-20261214    gcc-9.5.0  cocci
um          randconfig-r2102-20261214    gcc-14.4.0 cocci
um          randconfig-r2103-20261214    clang-24   cocci
um          randconfig-r2104-20261215    gcc-8.5.0  cocci
um          randconfig-r2302-20261215    clang-24   sparse
um          randconfig-r2302-20261215    gcc-14.4.0 sparse
um          randconfig-r2303-20261215    gcc-14.4.0 sparse
um          randconfig-r2304-20261214    clang-20   sparse
um          randconfig-r2305-20261215    clang-21   sparse
um          randconfig-r2306-20261215    gcc-9.5.0  sparse
um          randconfig-r2308-20261215    gcc-10.5.0 sparse
um          randconfig-r2308-20261215    gcc-9.5.0  sparse
um          randconfig-r2311-20261215    gcc-16.2.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2000-20261215    gcc-14
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2001-20261215    gcc-14
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2002-20261215    gcc-14
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2003-20261215    gcc-14
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2004-20261215    gcc-14
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2005-20261215    gcc-14
x86_64       randconfig-2006-20261214    gcc-14
x86_64       randconfig-2006-20261215    gcc-14
x86_64       randconfig-2007-20261214    gcc-14
x86_64       randconfig-2007-20261215    gcc-14
x86_64       randconfig-2008-20261214    gcc-14
x86_64       randconfig-2008-20261215    gcc-14
x86_64       randconfig-2009-20261214    gcc-14
x86_64       randconfig-2009-20261215    gcc-14
x86_64       randconfig-2010-20261214    gcc-14
x86_64       randconfig-2010-20261215    gcc-14
x86_64       randconfig-2011-20261214    gcc-14
x86_64       randconfig-2011-20261215    gcc-14
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2100-20261215    gcc-14     cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2101-20261215    gcc-14     cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2102-20261215    gcc-14     cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2103-20261215    gcc-14     cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2104-20261215    gcc-14     cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2105-20261215    gcc-14     cocci
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2200-20261215    clang-23   smatch
x86_64       randconfig-2300-20261214    clang-23   sparse
x86_64       randconfig-2300-20261215    clang-23   sparse
x86_64       randconfig-2301-20261214    clang-23   sparse
x86_64       randconfig-2301-20261215    clang-23   sparse
x86_64       randconfig-2302-20261214    clang-23   sparse
x86_64       randconfig-2302-20261215    clang-23   sparse
x86_64      randconfig-r2101-20261214    gcc-11.5.0 cocci
x86_64      randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2101-20261215    gcc-8.5.0  cocci
x86_64      randconfig-r2102-20261214    gcc-8.5.0  cocci
x86_64      randconfig-r2102-20261215    gcc-10.5.0 cocci
x86_64      randconfig-r2103-20261214    clang-24   cocci
x86_64      randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2105-20261215    clang-19   cocci
x86_64      randconfig-r2105-20261215    gcc-14.4.0 cocci
x86_64      randconfig-r2106-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2107-20261215    gcc-13.5.0 cocci
x86_64      randconfig-r2109-20261214    clang-22   cocci
x86_64      randconfig-r2109-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2110-20261214    clang-23   cocci
x86_64      randconfig-r2110-20261215    gcc-14     cocci
x86_64      randconfig-r2301-20261215    gcc-14.4.0 sparse
x86_64      randconfig-r2302-20261214    gcc-8.5.0  sparse
x86_64      randconfig-r2302-20261215    clang-23   sparse
x86_64      randconfig-r2303-20261214    clang-20   sparse
x86_64      randconfig-r2305-20261215    gcc-8.5.0  sparse
x86_64      randconfig-r2307-20261214    gcc-15.3.0 sparse
x86_64      randconfig-r2307-20261215    gcc-10.5.0 sparse
x86_64      randconfig-r2308-20261215    gcc-12.5.0 sparse
x86_64      randconfig-r2309-20261215    gcc-10.5.0 sparse
x86_64      randconfig-r2310-20261215    gcc-12.5.0 sparse
x86_64      randconfig-r2310-20261215    gcc-14.4.0 sparse
x86_64      randconfig-r2311-20261214    gcc-15.3.0 sparse
x86_64      randconfig-r2311-20261214    gcc-8.5.0  sparse
x86_64      randconfig-r2311-20261215    gcc-10.5.0 sparse
x86_64      randconfig-r2311-20261215    gcc-15.3.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                   alldefconfig    clang-24
xtensa          cadence_csp_defconfig    clang-22
xtensa          cadence_csp_defconfig    clang-24
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2000-20261215    gcc-15.3.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261215    gcc-15.3.0
xtensa       randconfig-2002-20261214    gcc-14
xtensa       randconfig-2002-20261215    gcc-14
xtensa       randconfig-2003-20261214    gcc-14
xtensa       randconfig-2003-20261215    gcc-14
xtensa       randconfig-2200-20261214    gcc-10.5.0 smatch
xtensa       randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa      randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2100-20261215    gcc-11.5.0 cocci
xtensa      randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2102-20261215    gcc-16.2.0 cocci
xtensa      randconfig-r2103-20261214    gcc-8.5.0  cocci
xtensa      randconfig-r2105-20261215    gcc-8.5.0  cocci
xtensa      randconfig-r2107-20261214    clang-22   cocci
xtensa      randconfig-r2108-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2108-20261215    gcc-10.5.0 cocci
xtensa      randconfig-r2110-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2110-20261215    gcc-15.3.0 cocci
xtensa      randconfig-r2111-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2300-20261215    clang-23   sparse
xtensa      randconfig-r2302-20261214    clang-20   sparse
xtensa      randconfig-r2304-20261214    gcc-10.5.0 sparse
xtensa      randconfig-r2305-20261214    clang-24   sparse
xtensa      randconfig-r2306-20261214    gcc-8.5.0  sparse
xtensa      randconfig-r2307-20261215    gcc-15.3.0 sparse
xtensa      randconfig-r2309-20261215    gcc-12.5.0 sparse
xtensa      randconfig-r2310-20261215    gcc-8.5.0  sparse
xtensa                 virt_defconfig    clang-24

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

