{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
{block name='header_banner'}
  <div class="header-banner">
    <p>A loja com a maior variedade e versatilidade do brasil!</p>
    {hook h='displayBanner'}
  </div>
{/block}

{block name='header_nav'}
  <nav class="header-nav">
    <div class="container">
      <div class="row">
    <div class="hidden-sm-down">
       <div class="col-md-5 col-xs-12">
            <div class="social-media">
				    		<p class="d-flex">
				    			<a href="#" class="d-flex align-items-center justify-content-center"><img width="38" height="38" src="https://img.icons8.com/fluency/38/facebook-new.png" alt="facebook-new"/></a>
				    			<a href="#" class="d-flex align-items-center justify-content-center"><img width="38" height="38" src="https://img.icons8.com/fluency/38/twitter-circled.png" alt="twitter-circled"/></a>
				    			<a href="#" class="d-flex align-items-center justify-content-center"><img width="38" height="38" src="https://img.icons8.com/fluency/38/instagram-new.png" alt="instagram-new"/></a>
                  <a href="./contact-us" class="d-flex align-items-center justify-content-center"><img width="38" height="38" src="https://img.icons8.com/fluency/38/paper-plane.png" alt="paper-plane"/></a>
				    		</p>
			      </div>
 {*           {hook h='displayNav1'} *}
          </div>
          <div class="col-md-7 right-nav">
              {hook h='displayNav2'}
          </div>
        </div>
        <div class="hidden-md-up text-sm-center mobile">
          <div class="float-xs-left" id="menu-icon">
            <i class="material-icons d-inline">&#xE5D2;</i>
          </div>
          <div class="float-xs-right" id="_mobile_cart"></div>
          <div class="float-xs-right" id="_mobile_user_info"></div>
          <div class="top-logo" id="_mobile_logo"></div>
          <div class="clearfix"></div>
        </div>
      </div>
    </div>
  </nav>
{/block}

{block name='header_top'}
  <div class="header-top">
    <div class="container">
       <div class="row">
        <div class="col-md-2 hidden-sm-down" id="_desktop_logo">
          {if $shop.logo_details}
            {if $page.page_name == 'index'}
              <h1>
                {renderLogo}
              </h1>
            {else}
              {renderLogo}
            {/if}
          {/if}
        </div>
        <div class="header-top-right col-md-10 col-sm-12 position-static">
          {hook h='displayTop'}
        </div>
      </div>
      <div id="mobile_top_menu_wrapper" class="row hidden-md-up" style="display:none;">
        <div class="js-top-menu mobile" id="_mobile_top_menu"></div>
        <div class="js-top-menu-bottom">
          <div id="_mobile_currency_selector"></div>
          <div id="_mobile_language_selector"></div>
          <div id="_mobile_contact_link"></div>
        </div>
      </div>
    </div>
  </div>
  <div class="menu-mega">
    <nav class="main-nav" aria-label="Navegação principal">
    <div class="main-nav__inner">
    <!-- Copa do Mundo -->
    <div class="nav-item nav-item--accent">
      <div class="nav-item__link">Todas as categorias
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
      </div>
      <div class="mega-menu">
        <div class="mega-menu__inner">
          <div class="mega-col">
              {hook h='displayLeftColumn'}
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Categorias</div>
            <ul class="mega-col__list">
              <li><a href="#">Camisas oficiais</a></li>
              <li><a href="#">Chuteiras</a></li>
              <li><a href="#">Bolas</a></li>
              <li><a href="#">Acessórios</a></li>
              <li><a href="#">Roupas</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Marcas</div>
            <ul class="mega-col__list">
              <li><a href="#">Nike</a></li>
              <li><a href="#">Adidas</a></li>
              <li><a href="#">Puma</a></li>
              <li><a href="#">New Balance</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Em destaque</div>
            <ul class="mega-col__list">
              <li><a href="#">Mais vendidos</a></li>
              <li><a href="#">Lançamentos</a></li>
              <li><a href="#">Ofertas</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-promo">
              <div class="mega-promo__bg"></div>
              <span class="mega-promo__icon">⚽</span>
              <div class="mega-promo__badge">🔥 Especial Copa</div>
              <div class="mega-promo__title">SELEÇÃO<br>BRASIL</div>
              <div class="mega-promo__sub">ATÉ 40% OFF</div>
              <a href="#" class="mega-promo__cta">Ver coleção →</a>
            </div>
          </div>
        </div>
      </div>
    </div>
    <div class="nav-item">
      <div class="nav-item__link"><a href="./new-products">#VersaNovos</a></div>
    </div>
    <div class="nav-item">
      <div class="nav-item__link"><a href="./best-sellers">Mais vendidos</a></div>
    </div>
    <div class="nav-item">
      <div class="nav-item__link"><a href="./prices-drop">Ofertas em geral</a></div>
    </div>
    <!-- Esportes -->
    <div class="nav-item">
      <div class="nav-item__link">
        Esportes
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
      </div>
      <div class="mega-menu">
        <div class="mega-menu__inner">
          <div class="mega-col">
            <div class="mega-col__title">A – F</div>
            <ul class="mega-col__list">
              <li><a href="#">Academia e Fitness</a></li>
              <li><a href="#">Aventura</a></li>
              <li><a href="#">Badminton</a></li>
              <li><a href="#">Ballet</a></li>
              <li><a href="#">Basquete</a></li>
              <li><a href="#">Beach Tennis</a></li>
              <li><a href="#">Beisebol</a></li>
              <li><a href="#">Boxe</a></li>
              <li><a href="#">Camping</a></li>
              <li><a href="#">Ciclismo</a></li>
              <li><a href="#">Corrida de Trilha</a></li>
              <li><a href="#">Corrida e Caminhada</a></li>
              <li><a href="#">Cross Training</a></li>
              <li><a href="#">Dança</a></li>
              <li><a href="#">E-Sports</a></li>
              <li><a href="#">Futebol</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">G – O</div>
            <ul class="mega-col__list">
              <li><a href="#">Frescobol</a></li>
              <li><a href="#">Futebol Americano</a></li>
              <li><a href="#">Futebol de Campo</a></li>
              <li><a href="#">Futebol Society</a></li>
              <li><a href="#">Futsal / Futebol de Salão</a></li>
              <li><a href="#">Futebol de Areia</a></li>
              <li><a href="#">Futevôlei</a></li>
              <li><a href="#">Handebol</a></li>
              <li><a href="#">Hidroginástica</a></li>
              <li><a href="#">Jiu-Jitsu</a></li>
              <li><a href="#">Judô</a></li>
              <li><a href="#">Karatê</a></li>
              <li><a href="#">Kickboxing</a></li>
              <li><a href="#">Jogos de Mesa</a></li>
              <li><a href="#">Musculação</a></li>
              <li><a href="#">Natação</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">P – Z</div>
            <ul class="mega-col__list">
              <li><a href="#">Padel</a></li>
              <li><a href="#">Patins</a></li>
              <li><a href="#">Pesca</a></li>
              <li><a href="#">Pickleball</a></li>
              <li><a href="#">Pilates</a></li>
              <li><a href="#">Rugby</a></li>
              <li><a href="#">Skate</a></li>
              <li><a href="#">Squash</a></li>
              <li><a href="#">Surf e Stand Up</a></li>
              <li><a href="#">Tennis</a></li>
              <li><a href="#">Treino Funcional</a></li>
              <li><a href="#">Trekking</a></li>
              <li><a href="#">Triathlon</a></li>
              <li><a href="#">Vôlei</a></li>
              <li><a href="#">Vôlei de Praia</a></li>
              <li><a href="#">Yoga</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Populares</div>
            <ul class="mega-col__list">
              <li><a href="#">🔥 Mais vendidos</a></li>
              <li><a href="#">⚡ Lançamentos</a></li>
              <li><a href="#">💰 Até R$99</a></li>
              <li><a href="#">🏷️ Outlet</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-promo">
              <div class="mega-promo__bg"></div>
              <span class="mega-promo__icon">🎾</span>
              <div class="mega-promo__badge">🏆 Destaque</div>
              <div class="mega-promo__title">O MELHOR<br>DO ESPORTE</div>
              <div class="mega-promo__sub">ATÉ 70% OFF</div>
              <a href="#" class="mega-promo__cta">Comprar agora →</a>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Calçados -->
    <div class="nav-item">
      <div class="nav-item__link">
        Calçados
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
      </div>
      <div class="mega-menu">
        <div class="mega-menu__inner">
          <div class="mega-col">
            <div class="mega-col__title">Por tipo</div>
            <ul class="mega-col__list">
              <li><a href="#">Tênis</a></li>
              <li><a href="#">Chuteiras</a></li>
              <li><a href="#">Sandálias</a></li>
              <li><a href="#">Botas</a></li>
              <li><a href="#">Sapatilhas</a></li>
              <li><a href="#">Sapatênis</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Por esporte</div>
            <ul class="mega-col__list">
              <li><a href="#">Corrida</a></li>
              <li><a href="#">Futebol</a></li>
              <li><a href="#">Academia</a></li>
              <li><a href="#">Basquete</a></li>
              <li><a href="#">Caminhada</a></li>
              <li><a href="#">Casual</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Marcas</div>
            <ul class="mega-col__list">
              <li><a href="#">Nike</a></li>
              <li><a href="#">Adidas</a></li>
              <li><a href="#">Asics</a></li>
              <li><a href="#">New Balance</a></li>
              <li><a href="#">Olympikus</a></li>
              <li><a href="#">Under Armour</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Destaques</div>
            <ul class="mega-col__list">
              <li><a href="#">Mais vendidos</a></li>
              <li><a href="#">Até R$199</a></li>
              <li><a href="#">Outlet</a></li>
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-promo">
              <div class="mega-promo__bg"></div>
              <span class="mega-promo__icon">👟</span>
              <div class="mega-promo__badge">⭐ Top Vendidos</div>
              <div class="mega-promo__title">TÊNIS<br>MAIS VENDIDOS</div>
              <div class="mega-promo__sub">Ver ranking 2025</div>
              <a href="#" class="mega-promo__cta">Ver todos →</a>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Roupas -->
    <div class="nav-item">
      <div class="nav-item__link">Acessórios</div>
    </div>

  </div>
</nav>
  </div>
  {hook h='displayNavFullWidth'}
{/block}
