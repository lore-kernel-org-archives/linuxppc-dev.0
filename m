Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AC0606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 04:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=XWsSyOI2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg2Q33BM3z2xL4;
	Thu, 03 Dec 2026 15:55:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=34.2.94.17
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796273755;
	cv=none; b=X9ssu90axfeSeD0P/Ki29ZO0vqKutdKwN/XXJg7yjlXL13O3EV5TnvZhBmxWINy3Cw1XsZBR2BSVAqn/i0E2Xt9Lc6Gw4rNT0Wq6pe6Z63kOeTTzWyF2CKJz4kjcFAHiBjPw5WXYbQGdCyIqUI/vhgl32disYoYcI33+NVPmOF/okw8u8n1s2ZAQVHWxKlGVxsJE1tKAK1bp2iDJiUfO6m9tYQ4J5yIG0UajpbWP3GCOVVwkZACd1MbXOa+gP2QDvN31968dVHog0oLz7H//39kPM5xdeu3klkwypjMkmlfgA7cg7XKbEh3OFscr5mfDAKZnN/GBLmd1cmrNtCKQZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796273755; c=relaxed/relaxed;
	bh=q5XRYHSsq+9nQK1SoxWk6kziHaO6BVWHBJaQJ5fttU0=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:References:
	 In-Reply-To:Content-Type; b=P1YLr1BfofqI7sHVLXuaqVDr8edK3xynpdv9iAOZUQcZIiXTzLyXT4iOTKsR0t5boOzLaQMlf7c9IoqJjjbdmMTKGfc8gl/TZ82pkilqcnNBrue2DT5Ynu2oaYfMaV0IbXBAQQQpWeo0gZpmiXfAZ1v+odYkxe/zcd32JCQki7t6O0CY8gc9CN78g5HazIocRnVunEqyJoGz5ByKrjFT2JWCM8SY8Bf9w/kiSi6ndJ53b/mGCmawZVBlA6G4tzOkv0XvAHEuG/o93WSmU6jOS8CzAar6iVrqblLGa5vHMztkR7fwzbMAX0hVSd/amWxkTnQNfIKmMIaHlVcH6u4QLQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com.au; dkim=pass (2048-bit key; unprotected) header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=XWsSyOI2; dkim-atps=neutral; spf=pass (client-ip=34.2.94.17; helo=sonic.asd.mail.yahoo.com; envelope-from=hypexed@yahoo.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=yahoo.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=yahoo.com.au header.i=@yahoo.com.au header.a=rsa-sha256 header.s=s2048 header.b=XWsSyOI2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=yahoo.com.au (client-ip=34.2.94.17; helo=sonic.asd.mail.yahoo.com; envelope-from=hypexed@yahoo.com.au; receiver=lists.ozlabs.org)
Received: from sonic.asd.mail.yahoo.com (sonic-asse2-0018.asd.mail.yahoo.com [34.2.94.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg2Q23bc9z2xKQ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 15:55:53 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com.au; s=s2048; t=1796273750; bh=q5XRYHSsq+9nQK1SoxWk6kziHaO6BVWHBJaQJ5fttU0=; h=Date:From:Subject:To:References:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=XWsSyOI2KqoeITt2zyP5Z8iad5GrJWceVPvvbZOr6ab6z98cs3VymVG8QnLJrRwidw8iDnYXGU5st5DCXocwwJuJotffZxjuYOS8jcdzrCE/M0u5JTlb6NgTAWMMTfyxGGLcxNaoRjSVYjrKml3DTdMgf977pzaC0TzmR40fU+tQ1Da15C7XOOnGog3+A++3ywJF52YleCqWubgF5hbjFB55zR8yduRUxzxdsv9mvWCZN8bqJ+eyMyacgSDiiGGA2+lHjG1aTXupQS4GNQmPwH6VJwmv1KBO7HKGmFc/x/YcgurWVkfXXayDxTK1Pduk/Q7vrAHa6Dx8UfAhp1yEog==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796273750; bh=jiIeQAjif1jB/Jt3Fc/ikjY1ky2o7B8zLkbQ2wEA/lQ=; h=X-Sonic-MF:Date:From:Subject:To:From:Subject; b=eEXRXm3neQPZ72jymMi1wdtbry5GhLEb+EnsEQblFHZtx0HmIuOq6IAYi7zZ2+Lm0Pg6wFABymhwkOdUbOgQbhgMMyEvAkaiADffjmW9nvDubJlhC+EEPRnNdDmcJRSsjNQj3NE6m41g18MPLu6cKHoJ4Sdo/mEQpCDzc9k9AwPUTmnGhP+mHLgzVvKpzsyRnsHv2DamWivbxeTmTRdeooJU/viZDHKvBadGvBclIlQzhFn7Fe45qv0M+KKwDBDlVxyMkzA8fc78KEGDuccMMjla5AAhEbGKdf1e+Bj2tfCoZoAmc8/hhpdd/wD9W8wBHaIkK0C+nqYQoz6GUMpslA==
X-YMail-OSG: TZ1hUUoVM1lnWMeS5sv6Et1TgkUPleugPGgv3WJLmvIzmBQviIQwUc3QNuKlmRd
 2TNHp80yH1.woRHGRBoCWk0I8hUmzC6A4aL2tsjfQlYlf.wu2xUaEW2Ou.W4M1GhsJzGNcaFgorv
 v13jYfeISA.SCBCHfh4BU.KqmdNpgdjzvS9pyBEWjUWrlS4p0vTrd9.eaNOOzlBA6CsgoDC0mGbl
 gx7EWJvIpUJhyZQDADui0BvZnwtEHE.44y64MXCNYTRJwtociIbxAtSFz8dn_KW7drSjK4KhpAbo
 _.tBVSzoVGsnMCAfrSl_9PtUdT4fmGL72em2lacxK9lZIVQZKXqhRlJohujp4KMckkXbKGvRwOqb
 8Hj3hxF8DOUI9lgWb_2BjQp1oCRBlpKgJoGpvvbbgUOYo6BfnffJ0nwaGgevjdYS2V.wrDYNvYvQ
 U1enH7HqfHgeNI2TOhX4uqYxdMKTqpL0mT8bF5m_VfmPv9GrhYrh1.TZfhXKGNo9bXtOBfi7bRf1
 .6ZnUQqRzoB9.KyoNgxHSqx82tLdvMPAYlnrZBcg8Tgce0P.oXPGqm9llgtTJkPRzOV3EjgEzHWp
 nKqyoejbzuSfGUhSVkI2dJbsSwK03U1hqBhf9acsU_L.3oSTMoyd81EnrmC2TwhjeqcPt4MBmYP.
 HQl8ApOJ4G40WBO6gRIcukyN6N1dhqQb5vpNy7r0oJZfl33iwdXriyaYJ.viyMKZiKosBnA74z3y
 _fQK5gplsWtcc4PmGBkV15ec0Vm1st4ZrhqZafb_Wgao_C2oHTnYfwjPO45KpvMLcIYDO18hvE2K
 rKyg1VhPynYcPtpvyBN0fUahO7_w4kFyCQOS00SYWAMvIxBa0CxEIQ1rsaRB4LYvfmchqZsbpvUO
 Gu3e3XCVwGxGlbBwKSxcyUYAwyL0kjWrPYmto0c4MD_iiHQKF5.i3yq8WNtweORLrYLC2iBWqvAq
 TJtLOYYDOMWxtb6dQYK91RgqAwJsKu9bKyCEHwXLR.fuYuqR_faEajY8T9hxdgoyi06SomNAd0Cn
 ShtSs1k78LhU9V_POFk0jV6lBbQSjxfrnHiPkrqJZcnd9VoCChLPq8dhN2epDu8hpFF55FvFDCVW
 VLWnRMuJSpqSjJCA3aA5ERHr47goksNebEn.xAId40aWd4TFbUpw5_yh_xUpmk5KJ7szIiNC0TU5
 2brIEvDhDHjTBdPct_P3mnAOohE538LZqUKB1BwMw7gv9kX3Z2t.1K00hXJLZ3GVyXt07IwzMMuF
 efBK4G4nv.IqCfdLA.G1IMrQ_TypM0aYO_zqpKGPBEP0MuzSq3_bVLGy192v.fSLAZvAXJLYLKIt
 kK9O2OdwE9mcI3x_IVPoa9LpEe2ha2OTAj8OJQKAdxD5lYoi8HE4qJMk_IbOHllQqgHUrmN3bQjd
 5DoCiFvYhgaFy_0KuKgKBlTyXSwQ1UWt9AI8vLM1GP84fQAhlV3G0gzTIHmgdo1pZJHbinYazrJ5
 EGWxG5uN4bvYZga9n.ZFWE.y_9K5QV7qMM98z7lTSJlPKb0hoe6NnsPvSPvx8zVwAblY9KPYedC2
 80wKv47uOPX0qzNkCviZ_gsrkxv42hOssRrWZek724QlBtHQU32N1K3FP95OepDLzWTGT7o4bacR
 XgMeDjgbZtSJxCsRWAQJ2iDVm_PHKr5EJSr9nRWW9zDRh3ll_u1ib1XEP24gnVScAW734ZkwbnKF
 wJjHz_ML8a0vOd5REE5.lD0uaOPmZagN_oYm3D9jWmIBBNQ_4FHkAcyvcumb8flEyIqa8TBnhITd
 N_O3a6xHrkuSM.g5GN4CLxdDgICWB.bKgRhEUU3Ddf267FZlSIPuSukz7n2nyLNU0DyY4xVm7C6U
 vA9leA3Km_rH3hYhQJSUePSGnwjmd6vqzw42_u_97SkOByTmT.CKxQC_TP.juFeHGZj_yB4OlWsM
 Ee9ep9JHAS_jVr29qR1q1LzWMIGdeJJigJwRt_ewe3jisCUywNENsAw_VjvhJG23MKILl.t4Ceiq
 _GtAsZGWDLTIoiIIbkODgRPgjz1hbPVnlzw--
X-Sonic-MF: <hypexed@yahoo.com.au>
X-Sonic-ID: 286fa042-24f3-48b5-a7db-bebceb8cbed9
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-asse2-prod-sonicconsumer-svc-103 with HTTP; Thu, 3 Dec 2026 04:55:50 +0000
Received: from dip102.lsn.gq1.yahoo.com ([67.195.161.111])
          by hello (SMTP) with SMTP ID 882309c2c5d05cabe4bca3dd865b09e6
          for <linuxppc-dev@lists.ozlabs.org>;
          Thu, 03 Dec 2026 04:55:49 +0000 (UTC)
Message-ID: <bf144ae4-76f5-489a-ba38-a383c084bea0@yahoo.com.au>
Date: Thu, 3 Dec 2026 15:55:46 +1100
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
User-Agent: Mozilla Thunderbird
From: Damien Stewart <hypexed@yahoo.com.au>
Subject: Re: [PREEMPT] Kernel panic - not syncing: stack-protector: Kernel
 stack is corrupted
To: linuxppc-dev@lists.ozlabs.org
References: <D0ECD6B8-7F15-48C8-87A4-DFE5F35A42D8@xenosoft.de>
 <EEB13352-2FD9-4169-B709-FF7822AA591F@xenosoft.de>
 <298e965b-6de2-43b6-a6c0-e844b115438b@linux.ibm.com>
 <51d298fc-6af2-380a-6ae1-05c0e674cc14@xenosoft.de>
Content-Language: en-US
In-Reply-To: <51d298fc-6af2-380a-6ae1-05c0e674cc14@xenosoft.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27159 mail.core.serving.mcws.prd.acl:role.token.mcws.jsmtp.yahoo
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello everyone.

On 26/11/26 4:32 pm, Christian Zigotzky wrote:
> It occurs sporadically during workloads. Disabling tracing did not 
> solve the issue.
>
> Log: 
> https://github.com/user-attachments/files/35445406/Nemo_kernel_preempt_with_stack_issue.log 
>
>
> Link to the bug report: https://github.com/chzigotzky/kernels/issues/22

I'm also gathering data on this and finding the bug to be very stubborn. 
I have a Debia/sid install which I booted with a 7.3.0 kernel build and 
it showed up immediately. Then a few boots later disappeared. I also 
have Debian based Mint install which I tested and produced the error 
from same kernel. From this I collected logs. However, the kernel is 
unwilling to give any stack trace and just stops dead with a function 
offset. I have a serial terminal attached I can collect logs from so it 
may need extra debug options enabled in config. Don't know why it gives 
barely any info since a panic is usually considered a major show 
stopper. Also stopping dead like that isn't helpful when it needs 
advanced debugging tools to extract the info live from dead kernel memory.

Linux version 7.3.0-powerpc64-smp (testuser@build02) 
(powerpc-linux-gnu-gcc (Debian 9.3.0-22) 9.3.0, GNU ld (GNU Binutils for 
Debian) 2.44) # SMP PREEMPT

I have found it can panic on boot, panic in use like editing inside a 
browser, or panic on shutdown.


In my case it has happened in: srcu_gp_start_if_needed+0x510/0x514

Some ASM near crash site:

c00000000014a508 <srcu_gp_start_if_needed>:
c00000000014a508:    3c 4c 02 0e     addis   r2,r12,526
c00000000014a50c:    38 42 95 f8     addi    r2,r2,-27144
c00000000014a510:    7c 08 02 a6     mflr    r0
c00000000014a514:    4b ef 78 f5     bl      c000000000041e08 <_mcount>

...

c00000000014a6e8:    e9 21 00 48     ld   r9,72(r1)
c00000000014a6ec:    e9 4a 08 70     ld      r10,2160(r10)
c00000000014a6f0:    7d 29 52 79     xor.    r9,r9,r10
c00000000014a6f4:    39 40 00 00     li      r10,0
c00000000014a6f8:    40 82 03 18     bne     c00000000014aa10 
<srcu_gp_start_if_needed+0x508>

...

c00000000014aa04:    60 00 00 00     nop
c00000000014aa08:    40 92 ff 24     bne     cr4,c00000000014a92c 
<srcu_gp_start_if_needed+0x424>
c00000000014aa0c:    4b ff ff 50     b       c00000000014a95c 
<srcu_gp_start_if_needed+0x454>
c00000000014aa10:    fa e1 00 58     std     r23,88(r1)
c00000000014aa14:    49 77 50 11     bl      c0000000018bfa24 
<__stack_chk_fail+0x8>
c00000000014aa18:    60 00 00 00     nop
c00000000014aa1c <call_srcu>:


That 0x510 offset should correspond to C00000000014AA18 
after __stack_chk_fail call. Which would be return address. I can see 
the routine at c00000000014a6f8 above is branching to c00000000014aa10 
when the stack canary fails.


In the source tree from function here:

https://github.com/torvalds/linux/blob/v7.3/kernel/rcu/srcutree.c#L1284


Would also help if some small code could be written that causes 
the srcu_gp_start_if_needed function to always fail with a stress test.


Now, I also found this article on a stack crash from same function. So 
this looks like an old issue. Possibly due to compiler clobbering over 
r13 and the paca, which I recently found out what it was, due to 
compiler optimising away and effectively killing the canary.

https://www.joelfernandes.org/blog/2023-04-25/ppc-stack-guards.html



-- 
My regards,

Damien Stewart.


